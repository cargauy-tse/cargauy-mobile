import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/empresa.dart';
import '../../domain/models/enums_guia.dart';
import '../../domain/models/error_sincronizacion.dart';
import '../../utils/logger.dart';
import '../../utils/result.dart';
import '../services/local/app_database.dart';
import '../services/local/daos/empresas_dao.dart';
import '../services/remote/api_client.dart';
import '../services/remote/dtos/empresa_dto.dart';
import 'errores_sincronizacion.dart';

part 'repositorio_empresas.g.dart';

@Riverpod(keepAlive: true)
RepositorioEmpresas repositorioEmpresas(Ref ref) => RepositorioEmpresas(
  dao: ref.watch(appDatabaseProvider).empresasDao,
  api: ref.watch(apiClientProvider),
);

/// Empresas del chofer, en caché local para mostrar el nombre en cada guía y
/// filtrar por empresa.
class RepositorioEmpresas {
  RepositorioEmpresas({required this._dao, required this._api});

  static const _log = Logger('RepositorioEmpresas');

  final EmpresasDao _dao;
  final ApiClient _api;

  Stream<List<Empresa>> observarEmpresas() => _dao.observarEmpresas().map(
    (filas) => [for (final f in filas) f.aDominio()],
  );

  Future<Result<void>>? _refrescoEnCurso;

  /// Las llamadas concurrentes (las dos listas de guías al volver a la app)
  /// comparten el request.
  Future<Result<void>> refrescar() => _refrescoEnCurso ??= _refrescar()
      .whenComplete(() => _refrescoEnCurso = null);

  Future<Result<void>> _refrescar() async {
    final List<EmpresasCompanion> filas;
    try {
      final dtos = await _api.listarMisEmpresas();
      filas = [for (final dto in dtos) dto.aFila()];
    } on DioException catch (e) {
      _log.info('No se pudieron traer las empresas: ${e.type}');
      return Result.error(ErrorSincronizacion(tipoErrorSincronizacion(e)));
    } on TypeError catch (e, st) {
      _log.warning('Respuesta inesperada de /empresas/mias', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }

    try {
      await _dao.reemplazarTodas(filas);
    } on Exception catch (e, st) {
      _log.severe('No se pudieron guardar las empresas', e, st);
      return const Result.error(
        ErrorSincronizacion(TipoErrorSincronizacion.desconocido),
      );
    }
    return const Result.ok(null);
  }
}

extension on EmpresaDto {
  EmpresasCompanion aFila() => EmpresasCompanion.insert(
    id: id,
    nombre: nombre,
    numero: numero,
    // El rubro solo es informativo: uno nuevo no justifica perder la empresa.
    rubro: Rubro.desdeCodigo(rubro) ?? Rubro.otro,
  );
}

extension on FilaEmpresa {
  Empresa aDominio() =>
      Empresa(id: id, nombre: nombre, numero: numero, rubro: rubro);
}
