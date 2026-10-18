import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/error_sincronizacion.dart';
import '../../domain/models/vehiculo.dart';
import '../../utils/logger.dart';
import '../../utils/result.dart';
import '../services/local/app_database.dart';
import '../services/local/daos/vehiculos_dao.dart';
import '../services/remote/api_client.dart';
import '../services/remote/dtos/vehiculo_dto.dart';
import 'errores_sincronizacion.dart';

part 'repositorio_vehiculos.g.dart';

@Riverpod(keepAlive: true)
RepositorioVehiculos repositorioVehiculos(Ref ref) => RepositorioVehiculos(
  dao: ref.watch(appDatabaseProvider).vehiculosDao,
  api: ref.watch(apiClientProvider),
);

/// Vehículos de las guías del chofer, en caché local para verlos sin
/// conexión. No hay un listado de "mis vehículos": se piden de a uno.
class RepositorioVehiculos {
  RepositorioVehiculos({required this._dao, required this._api});

  static const _log = Logger('RepositorioVehiculos');

  final VehiculosDao _dao;
  final ApiClient _api;

  final _refrescosEnCurso = <String, Future<Result<void>>>{};
  Future<void>? _precargaEnCurso;

  /// `null` mientras no esté en caché.
  Stream<Vehiculo?> observarVehiculo(String id) =>
      _dao.observarVehiculo(id).map((fila) => fila?.aDominio());

  /// Trae el vehículo y lo guarda. Si falla, lo local queda como estaba. Las
  /// llamadas concurrentes por el mismo id comparten el request.
  Future<Result<void>> refrescar(String id) =>
      _refrescosEnCurso[id] ??= _refrescar(id).whenComplete(() {
        // Sin devolver lo que saca: `whenComplete` esperaría a este mismo
        // Future y nunca terminaría.
        _refrescosEnCurso.remove(id);
      });

  Future<Result<void>> _refrescar(String id) async {
    final VehiculosCompanion fila;
    try {
      fila = (await _api.obtenerVehiculo(id)).aFila();
    } on DioException catch (e) {
      _log.info('No se pudo traer el vehículo $id: ${e.type}');
      return Result.error(ErrorSincronizacion(tipoErrorSincronizacion(e)));
    } on TypeError catch (e, st) {
      _log.warning('Respuesta inesperada de /vehiculos/$id', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }

    try {
      await _dao.guardar(fila);
    } on Exception catch (e, st) {
      _log.severe('No se pudo guardar el vehículo $id', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }
    return const Result.ok(null);
  }

  /// Trae los vehículos de las guías locales que no están en caché, para
  /// tenerlos si después se queda sin conexión, y borra los que ya no usa
  /// ninguna guía. Corta al primer error de conexión.
  Future<void> precargarFaltantes() => _precargaEnCurso ??=
      _precargarFaltantes().whenComplete(() => _precargaEnCurso = null);

  Future<void> _precargarFaltantes() async {
    final List<String> ids;
    try {
      await _dao.borrarHuerfanos();
      ids = await _dao.idsFaltantes();
    } on Exception catch (e, st) {
      _log.severe('No se pudieron leer los vehículos locales', e, st);
      return;
    }
    // De a uno: suelen ser pocos y así no se satura una red mala.
    for (final id in ids) {
      if (await refrescar(id) case Error(
        error: ErrorSincronizacion(tipo: TipoErrorSincronizacion.sinConexion),
      )) {
        return;
      }
    }
  }
}

extension on VehiculoDto {
  VehiculosCompanion aFila() => VehiculosCompanion.insert(
    id: id,
    matricula: matricula,
    marca: marca,
    modelo: modelo,
    peso: peso,
    capacidad: capacidad,
    empresaId: empresaId,
  );
}

extension on FilaVehiculo {
  Vehiculo aDominio() => Vehiculo(
    id: id,
    matricula: matricula,
    marca: marca,
    modelo: modelo,
    peso: peso,
    capacidad: capacidad,
    empresaId: empresaId,
  );
}
