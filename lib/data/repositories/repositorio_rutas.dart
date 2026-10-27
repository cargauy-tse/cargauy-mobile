import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/coordenada.dart';
import '../../domain/models/error_sincronizacion.dart';
import '../../domain/models/ruta_guia.dart';
import '../../utils/logger.dart';
import '../../utils/polilinea.dart';
import '../../utils/result.dart';
import '../services/local/app_database.dart';
import '../services/local/daos/rutas_guia_dao.dart';
import '../services/remote/api_client.dart';
import '../services/remote/dtos/error_api_dto.dart';
import '../services/remote/dtos/ruta_guia_dto.dart';
import 'errores_sincronizacion.dart';

part 'repositorio_rutas.g.dart';

@Riverpod(keepAlive: true)
RepositorioRutas repositorioRutas(Ref ref) => RepositorioRutas(
  dao: ref.watch(appDatabaseProvider).rutasGuiaDao,
  api: ref.watch(apiClientProvider),
);

/// Rutas esperadas de las guías del chofer, en caché local para verlas sin
/// conexión. Solo cambian si el encargado modifica la guía.
class RepositorioRutas {
  RepositorioRutas({required this._dao, required this._api});

  static const _log = Logger('RepositorioRutas');

  final RutasGuiaDao _dao;
  final ApiClient _api;

  final _refrescosEnCurso = <String, Future<Result<void>>>{};
  Future<void>? _precargaEnCurso;

  Stream<EstadoRuta> observarRuta(String guiaId) =>
      _dao.observarRuta(guiaId).map(_aEstado);

  /// Trae la ruta y la guarda (también que no tiene). Si falla, lo local queda
  /// como estaba. Las llamadas concurrentes por la misma guía comparten el
  /// request.
  Future<Result<void>> refrescar(String guiaId) =>
      _refrescosEnCurso[guiaId] ??= _refrescar(guiaId).whenComplete(() {
        // Sin devolver lo que saca: `whenComplete` esperaría a este mismo
        // Future y nunca terminaría.
        _refrescosEnCurso.remove(guiaId);
      });

  Future<Result<void>> _refrescar(String guiaId) async {
    RutasGuiaCompanion fila;
    try {
      fila = (await _api.obtenerRuta(guiaId)).aFila(guiaId);
    } on DioException catch (e) {
      if (!_esSinRuta(e)) {
        _log.info('No se pudo traer la ruta de $guiaId: ${e.type}');
        return Result.error(ErrorSincronizacion(tipoErrorSincronizacion(e)));
      }
      // Los `null` explícitos: si ya tenía ruta, el upsert solo pisa las
      // columnas presentes.
      fila = RutasGuiaCompanion.insert(
        guiaId: guiaId,
        polilinea: const Value(null),
        distanciaKm: const Value(null),
        duracionSegundos: const Value(null),
      );
    } on TypeError catch (e, st) {
      _log.warning('Respuesta inesperada de /guias/$guiaId/ruta', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }

    try {
      await _dao.guardar(fila);
    } on Exception catch (e, st) {
      _log.severe('No se pudo guardar la ruta de $guiaId', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }
    return const Result.ok(null);
  }

  /// Trae las rutas de las guías locales que no están en caché, para tenerlas
  /// si después se queda sin conexión, y borra las de guías que ya no están.
  /// Corta al primer error de conexión.
  Future<void> precargarFaltantes() => _precargaEnCurso ??=
      _precargarFaltantes().whenComplete(() => _precargaEnCurso = null);

  Future<void> _precargarFaltantes() async {
    final List<String> ids;
    try {
      await _dao.borrarHuerfanos();
      ids = await _dao.idsFaltantes();
    } on Exception catch (e, st) {
      _log.severe('No se pudieron leer las rutas locales', e, st);
      return;
    }
    // De a una: suelen ser pocas y así no se satura una red mala.
    for (final id in ids) {
      if (await refrescar(id) case Error(
        error: ErrorSincronizacion(tipo: TipoErrorSincronizacion.sinConexion),
      )) {
        return;
      }
    }
  }

  EstadoRuta _aEstado(FilaRutaGuia? fila) {
    if (fila == null) return const EstadoRuta.noCacheada();
    final polilinea = fila.polilinea;
    final distancia = fila.distanciaKm;
    final duracion = fila.duracionSegundos;
    if (polilinea == null || distancia == null || duracion == null) {
      return const EstadoRuta.sinRuta();
    }
    final List<Coordenada> puntos;
    try {
      puntos = decodificarPolilinea(polilinea);
    } on FormatException catch (e) {
      _log.warning('Polilínea inválida para la guía ${fila.guiaId}', e);
      return const EstadoRuta.sinRuta();
    }
    return EstadoRuta.disponible(
      RutaGuia(
        puntos: puntos,
        distanciaKm: distancia,
        duracion: Duration(seconds: duracion),
      ),
    );
  }

  /// 404 porque la guía es anterior a la funcionalidad. Cualquier otro 404
  /// (`GUIA_NO_ENCONTRADA`) es un error.
  static bool _esSinRuta(DioException e) {
    final respuesta = e.response;
    if (respuesta?.statusCode != 404) return false;
    final cuerpo = respuesta?.data;
    if (cuerpo is! Map<String, dynamic>) return false;
    try {
      return ErrorApiDto.fromJson(cuerpo).codigo == 'RUTA_NO_ENCONTRADA';
    } on TypeError {
      return false;
    }
  }
}

extension on RutaGuiaDto {
  RutasGuiaCompanion aFila(String guiaId) => RutasGuiaCompanion.insert(
    guiaId: guiaId,
    polilinea: Value(polilinea),
    distanciaKm: Value(distanciaKm),
    duracionSegundos: Value(duracionSegundos),
  );
}
