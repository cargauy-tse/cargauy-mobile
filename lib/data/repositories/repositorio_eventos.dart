import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/coordenada.dart';
import '../../domain/models/enums_evento.dart';
import '../../domain/models/error_evento.dart';
import '../../domain/models/error_sincronizacion.dart';
import '../../domain/models/evento_viaje.dart';
import '../../utils/logger.dart';
import '../../utils/result.dart';
import '../services/local/almacen_fotos_eventos.dart';
import '../services/local/app_database.dart';
import '../services/local/daos/eventos_dao.dart';
import '../services/remote/api_client.dart';
import '../services/remote/dtos/evento_dto.dart';
import '../services/sincronizacion/sincronizador_eventos.dart';
import '../services/ubicacion/servicio_ubicacion.dart';
import 'errores_sincronizacion.dart';
import 'repositorio_auth.dart';

part 'repositorio_eventos.g.dart';

@Riverpod(keepAlive: true)
RepositorioEventos repositorioEventos(Ref ref) => RepositorioEventos(
  dao: ref.watch(appDatabaseProvider).eventosDao,
  api: ref.watch(apiClientProvider),
  fotos: ref.watch(almacenFotosEventosProvider),
  ubicacion: ref.watch(servicioUbicacionProvider).ubicacionActual,
  ciActual: () => ref.read(repositorioAuthProvider).sesionActual?.ci,
  alRegistrar: () =>
      unawaited(ref.read(sincronizadorEventosProvider).solicitar()),
);

/// Eventos del viaje. Registrar solo los guarda en la base local; el
/// [SincronizadorEventos] los envía cuando puede.
class RepositorioEventos {
  RepositorioEventos({
    required this._dao,
    required this._api,
    required this._fotos,
    required this._ubicacion,
    required this._ciActual,
    required this._alRegistrar,
    DateTime Function()? ahora,
    String Function()? nuevoId,
  }) : _ahora = ahora ?? DateTime.now,
       _nuevoId = nuevoId ?? const Uuid().v4;

  static const _log = Logger('RepositorioEventos');

  final EventosDao _dao;
  final ApiClient _api;
  final AlmacenFotosEventos _fotos;

  /// Ubicación actual del dispositivo; `null` si no se pudo obtener.
  final Future<Coordenada?> Function() _ubicacion;
  final String? Function() _ciActual;
  final void Function() _alRegistrar;
  final DateTime Function() _ahora;
  final String Function() _nuevoId;

  final _refrescosEnCurso = <String, Future<Result<void>>>{};

  /// En orden cronológico.
  Stream<List<EventoViaje>> observarEventos(String guiaId) => _dao
      .observarEventos(guiaId)
      .map((filas) => [for (final f in filas) f.aDominio()]);

  /// Pendientes y rechazados: los que se pierden al cerrar sesión.
  Future<int> contarNoEnviados() => _dao.contarNoEnviados();

  /// Guarda el evento (y una copia de [fotos]) para enviarlo, con la hora y
  /// la ubicación actuales del dispositivo. Sin ubicación se guarda igual.
  /// No espera al envío.
  Future<Result<void>> registrar({
    required String guiaId,
    required TipoEvento tipo,
    double? peso,
    String? descripcion,
    List<String> fotos = const [],
  }) async {
    final ci = _ciActual();
    if (ci == null) {
      _log.warning('Registro de evento sin sesión');
      return const Result.error(ErrorRegistroEvento());
    }
    final id = _nuevoId();
    // La hora es la del registro, no la de cuando llegó la ubicación.
    final timestamp = _ahora().toUtc();
    final ubicacion = await _ubicacion();
    var rutas = const <String>[];
    try {
      rutas = await _fotos.guardar(id, fotos);
      await _dao.insertar(
        EventosCompanion.insert(
          id: id,
          guiaId: guiaId,
          tipo: tipo,
          timestamp: timestamp,
          peso: Value(peso),
          descripcion: Value(descripcion),
          latitud: Value(ubicacion?.latitud),
          longitud: Value(ubicacion?.longitud),
          estadoEnvio: EstadoEnvioEvento.pendiente,
          orden: 0,
          choferCi: ci,
        ),
        rutas,
      );
    } on Exception catch (e, st) {
      _log.severe('No se pudo guardar el evento', e, st);
      await _fotos.borrar(rutas);
      return const Result.error(ErrorRegistroEvento());
    }
    _alRegistrar();
    return const Result.ok(null);
  }

  /// Reemplaza los eventos enviados de la guía por los del backend. Los que
  /// faltan enviar quedan. Las llamadas concurrentes por la misma guía
  /// comparten el request.
  Future<Result<void>> refrescar(String guiaId) =>
      _refrescosEnCurso[guiaId] ??= _refrescar(guiaId).whenComplete(() {
        _refrescosEnCurso.remove(guiaId);
      });

  Future<Result<void>> _refrescar(String guiaId) async {
    final ci = _ciActual();
    if (ci == null) {
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }
    final List<EventoDto> dtos;
    try {
      dtos = await _api.listarEventos(guiaId);
    } on DioException catch (e) {
      _log.info('No se pudieron traer los eventos de $guiaId: ${e.type}');
      return Result.error(ErrorSincronizacion(tipoErrorSincronizacion(e)));
    } on TypeError catch (e, st) {
      _log.warning('Respuesta inesperada de /guias/$guiaId/eventos', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }

    final filas = <EventosCompanion>[];
    for (final dto in dtos) {
      final fila = dto.aFila(ci);
      if (fila == null) {
        _log.warning('Evento ${dto.id} de tipo desconocido, se ignora');
      } else {
        filas.add(fila);
      }
    }
    try {
      await _fotos.borrar(await _dao.reemplazarEnviados(guiaId, filas));
    } on Exception catch (e, st) {
      _log.severe('No se pudieron guardar los eventos', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }
    return const Result.ok(null);
  }

  /// El chofer ya vio el error.
  Future<void> descartarRechazado(String id) => _dao.descartarRechazado(id);

  /// Borra las fotos que ya no son de ningún evento en cola.
  Future<void> borrarFotosHuerfanas() async {
    try {
      await _fotos.borrarHuerfanas(await _dao.rutasEnUso());
    } on Exception catch (e, st) {
      _log.warning('No se pudieron borrar las fotos huérfanas', e, st);
    }
  }
}

extension on EventoDto {
  /// `null` si no se reconoce el tipo.
  EventosCompanion? aFila(String choferCi) {
    final tipo = TipoEvento.desdeCodigo(this.tipo);
    if (tipo == null) return null;
    return EventosCompanion.insert(
      id: id,
      guiaId: guiaId,
      tipo: tipo,
      timestamp: timestamp,
      peso: Value(peso),
      descripcion: Value(descripcion),
      cantidadFotos: Value(archivos?.length ?? 0),
      autogenerado: Value(autogenerado),
      latitud: Value(ubicacion?.latitud),
      longitud: Value(ubicacion?.longitud),
      estadoEnvio: EstadoEnvioEvento.enviado,
      orden: 0,
      choferCi: choferCi,
    );
  }
}

extension on FilaEventoConFotos {
  EventoViaje aDominio() => EventoViaje(
    id: evento.id,
    guiaId: evento.guiaId,
    tipo: evento.tipo,
    timestamp: evento.timestamp,
    peso: evento.peso,
    descripcion: evento.descripcion,
    // Mientras está en cola las fotos son las guardadas en el dispositivo.
    cantidadFotos: evento.estadoEnvio == EstadoEnvioEvento.pendiente
        ? fotosLocales
        : evento.cantidadFotos,
    autogenerado: evento.autogenerado,
    ubicacion: switch ((evento.latitud, evento.longitud)) {
      (final latitud?, final longitud?) => Coordenada(
        latitud: latitud,
        longitud: longitud,
      ),
      _ => null,
    },
    estadoEnvio: evento.estadoEnvio,
    rechazo: evento.estadoEnvio == EstadoEnvioEvento.rechazado
        ? TipoRechazoEvento.desdeCodigo(evento.codigoRechazo)
        : null,
  );
}
