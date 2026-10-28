import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/coordenada.dart';
import '../../domain/models/enums_guia.dart';
import '../../domain/models/error_sincronizacion.dart';
import '../../domain/models/guia.dart';
import '../../utils/formato_fecha.dart';
import '../../utils/logger.dart';
import '../../utils/result.dart';
import '../services/local/app_database.dart';
import '../services/local/daos/guias_dao.dart';
import '../services/remote/api_client.dart';
import '../services/remote/dtos/guia_dto.dart';
import 'errores_sincronizacion.dart';

part 'repositorio_guias.g.dart';

@Riverpod(keepAlive: true)
RepositorioGuias repositorioGuias(Ref ref) => RepositorioGuias(
  dao: ref.watch(appDatabaseProvider).guiasDao,
  api: ref.watch(apiClientProvider),
);

/// Guías del chofer: las vigentes y el historial (finalizadas y no
/// realizadas). Se leen siempre de la base local; [refrescar] la reemplaza
/// con una foto del servidor de las vigentes y de los últimos
/// [diasHistorial] días del historial. Las más viejas no se vuelven a pedir
/// y quedan como estaban.
class RepositorioGuias {
  RepositorioGuias({
    required this._dao,
    required this._api,
    DateTime Function()? ahora,
  }) : _ahora = ahora ?? DateTime.now;

  static const _log = Logger('RepositorioGuias');

  /// Con 100 por página son 5000 guías de cada tipo: más que eso es un
  /// error.
  static const maxPaginas = 50;

  /// Cuántos días hacia atrás se sincroniza el historial, según la fecha del
  /// viaje.
  static const diasHistorial = 30;

  final GuiasDao _dao;
  final ApiClient _api;
  final DateTime Function() _ahora;

  Future<Result<void>>? _refrescoEnCurso;

  /// Las vigentes o, si [historicas], las finalizadas y no realizadas
  /// (contando los eventos sin enviar).
  Stream<List<Guia>> observarGuias({
    String? empresaId,
    bool historicas = false,
  }) => _dao
      .observarGuias(empresaId: empresaId, historicas: historicas)
      .map((filas) => [for (final f in filas) f.aDominio()]);

  /// `null` si la guía no está en la base local.
  Stream<Guia?> observarGuia(String id) =>
      _dao.observarGuia(id).map((fila) => fila?.aDominio());

  /// La guía con el viaje en curso (también si el inicio no se envió);
  /// `null` si no hay ninguna.
  Stream<Guia?> observarGuiaEnCurso() => observarGuias().map(
    (guias) => guias.where((g) => g.estado == EstadoGuia.enCurso).firstOrNull,
  );

  Stream<Map<String, int>> observarCantidadPorEmpresa({
    bool historicas = false,
  }) => _dao.observarCantidadPorEmpresa(historicas: historicas);

  Stream<DateTime?> observarUltimaSincronizacion() =>
      _dao.observarUltimaSincronizacion();

  /// Trae todas las páginas de las vigentes y del historial reciente, y
  /// recién ahí reemplaza las guías locales. Si falla cualquier página no
  /// toca nada: una foto parcial borraría guías que siguen asignadas (o que
  /// recién pasaron al historial). Las llamadas concurrentes comparten el
  /// request.
  Future<Result<void>> refrescar() => _refrescoEnCurso ??= _refrescar()
      .whenComplete(() => _refrescoEnCurso = null);

  Future<Result<void>> _refrescar() async {
    final ahora = _ahora();
    final desde = DateTime(ahora.year, ahora.month, ahora.day - diasHistorial);
    final List<GuiaDto> dtos;
    try {
      final [vigentes, historial] = await Future.wait([
        _traerTodas(vigentes: true),
        _traerTodas(vigentes: false, fechaDesde: desde),
      ]);
      dtos = [...vigentes, ...historial];
    } on _DemasiadasGuias catch (e) {
      _log.severe('Demasiadas guías: ${e.totalElementos}');
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    } on DioException catch (e) {
      _log.info('No se pudieron traer las guías: ${e.type}');
      return Result.error(ErrorSincronizacion(tipoErrorSincronizacion(e)));
    } on TypeError catch (e, st) {
      // `fromJson` con un cuerpo que no tiene la forma esperada.
      _log.warning('Respuesta inesperada de /guias/mias', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }

    final filas = <GuiasCompanion>[];
    final conservar = <String>{};
    for (final dto in dtos) {
      final fila = dto.aFila();
      if (fila == null) {
        // Probablemente un valor nuevo del backend: se deja la versión local
        // (si hay) en vez de borrarla.
        _log.warning('Guía ${dto.id} con valores desconocidos, se ignora');
        conservar.add(dto.id);
      } else {
        filas.add(fila);
      }
    }

    try {
      await _dao.reconciliar(
        filas,
        conservar: conservar,
        desde: formatearDia(desde),
        ahora: ahora,
      );
    } on Exception catch (e, st) {
      _log.severe('No se pudieron guardar las guías', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }
    return const Result.ok(null);
  }

  Future<List<GuiaDto>> _traerTodas({
    required bool vigentes,
    DateTime? fechaDesde,
  }) async {
    final dtos = <GuiaDto>[];
    for (var pagina = 1; ; pagina++) {
      final respuesta = await _api.listarMisGuias(
        pagina: pagina,
        vigentes: vigentes,
        fechaDesde: fechaDesde,
      );
      if (respuesta.totalPaginas > maxPaginas) {
        throw _DemasiadasGuias(respuesta.totalElementos);
      }
      dtos.addAll(respuesta.contenido);
      if (pagina >= respuesta.totalPaginas) return dtos;
    }
  }
}

class _DemasiadasGuias implements Exception {
  const _DemasiadasGuias(this.totalElementos);

  final int totalElementos;
}

extension on GuiaDto {
  /// `null` si algún enum o la fecha no se reconocen.
  GuiasCompanion? aFila() {
    final rubro = Rubro.desdeCodigo(rubroCliente);
    final tipo = TipoCarga.desdeCodigo(tipoCarga);
    final estado = EstadoGuia.desdeCodigo(this.estado);
    if (rubro == null ||
        tipo == null ||
        estado == null ||
        _parsearFecha(fecha) == null) {
      return null;
    }
    return GuiasCompanion.insert(
      id: id,
      empresaId: empresaId,
      rubroCliente: rubro,
      tipoCarga: tipo,
      pesoCarga: pesoCarga,
      fecha: fecha,
      origen: origen,
      destino: destino,
      latitudOrigen: ubicacionOrigen.latitud,
      longitudOrigen: ubicacionOrigen.longitud,
      latitudDestino: ubicacionDestino.latitud,
      longitudDestino: ubicacionDestino.longitud,
      estado: estado,
      vehiculoId: Value(vehiculoId),
      choferId: Value(choferId),
      creado: creado,
    );
  }
}

extension on FilaGuiaConEmpresa {
  Guia aDominio() => Guia(
    id: guia.id,
    empresaId: guia.empresaId,
    empresaNombre: empresaNombre,
    rubroCliente: guia.rubroCliente,
    tipoCarga: guia.tipoCarga,
    pesoCarga: guia.pesoCarga,
    // Validada al guardarla.
    fecha: _parsearFecha(guia.fecha)!,
    origen: guia.origen,
    destino: guia.destino,
    ubicacionOrigen: Coordenada(
      latitud: guia.latitudOrigen,
      longitud: guia.longitudOrigen,
    ),
    ubicacionDestino: Coordenada(
      latitud: guia.latitudDestino,
      longitud: guia.longitudDestino,
    ),
    estado: estadoEfectivo(guia.estado, conInicio: conInicio, conFin: conFin),
    vehiculoId: guia.vehiculoId,
    choferId: guia.choferId,
    creado: guia.creado,
  );
}

/// El estado del servidor adelantado según los eventos locales: un viaje
/// solo avanza, así que un inicio o fin sin enviar ya cuenta.
EstadoGuia estadoEfectivo(
  EstadoGuia servidor, {
  required bool conInicio,
  required bool conFin,
}) {
  if (servidor == EstadoGuia.finalizada || conFin) return EstadoGuia.finalizada;
  if (servidor == EstadoGuia.enCurso || conInicio) return EstadoGuia.enCurso;
  return servidor;
}

/// `YYYY-MM-DD` → medianoche local. `DateTime.parse` acepta más formatos, así
/// que se exige el exacto.
DateTime? _parsearFecha(String fecha) {
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(fecha);
  if (m == null) return null;
  return DateTime(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
}
