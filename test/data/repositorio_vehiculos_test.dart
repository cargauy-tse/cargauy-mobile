import 'package:carga_uy/data/repositories/repositorio_guias.dart';
import 'package:carga_uy/data/repositories/repositorio_vehiculos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/error_sincronizacion.dart';
import 'package:carga_uy/domain/models/vehiculo.dart';
import 'package:carga_uy/utils/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late AdaptadorHttpFalso http;
  late RepositorioVehiculos repositorio;

  ApiClient api((int, Object?) Function(RequestFalso) responder) {
    http = AdaptadorHttpFalso(responder);
    return ApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
        ..httpClientAdapter = http,
    );
  }

  void crear((int, Object?) Function(RequestFalso) responder) => repositorio =
      RepositorioVehiculos(dao: db.vehiculosDao, api: api(responder));

  /// Guarda guías locales con esos vehículos.
  Future<void> guiasCon(List<String?> vehiculoIds) async {
    final guias = RepositorioGuias(
      dao: db.guiasDao,
      api: api(
        (_) => (
          200,
          paginaJson([
            for (final (i, v) in vehiculoIds.indexed)
              guiaJson(id: 'g$i', vehiculoId: v),
          ]),
        ),
      ),
    );
    expect(await guias.refrescar(), isA<Ok<void>>());
  }

  (int, Object?) sinRed(RequestFalso _) => throw DioException.connectionError(
    requestOptions: RequestOptions(),
    reason: 'sin red',
  );

  Future<Vehiculo?> local(String id) => repositorio.observarVehiculo(id).first;

  setUp(() => db = createTestDatabase());
  tearDown(() => db.close());

  test('refrescar trae el vehículo y lo guarda', () async {
    crear((_) => (200, vehiculoJson()));
    expect(await local('v1'), isNull);

    expect(await repositorio.refrescar('v1'), isA<Ok<void>>());

    expect(http.requests.single.ruta, '/vehiculos/v1');
    expect(
      await local('v1'),
      const Vehiculo(
        id: 'v1',
        matricula: 'SBC 4821',
        marca: 'Volvo',
        modelo: 'FH',
        peso: 8000,
        capacidad: 25000.5,
        empresaId: 'e1',
      ),
    );
  });

  test('sin conexión devuelve el error y conserva el local', () async {
    crear((_) => (200, vehiculoJson()));
    await repositorio.refrescar('v1');
    crear(sinRed);

    final resultado = await repositorio.refrescar('v1');

    expect(
      resultado,
      isA<Error<void>>().having(
        (e) => (e.error as ErrorSincronizacion).tipo,
        'tipo',
        TipoErrorSincronizacion.sinConexion,
      ),
    );
    expect(await local('v1'), isNotNull);
  });

  test('las llamadas concurrentes comparten el request', () async {
    crear((_) => (200, vehiculoJson()));

    await Future.wait([
      repositorio.refrescar('v1'),
      repositorio.refrescar('v1'),
    ]);

    expect(http.requests, hasLength(1));
  });

  test(
    'precargarFaltantes trae solo los que faltan y borra los que sobran',
    () async {
      await guiasCon(['v1', 'v2', 'v2', null]);
      crear((r) => (200, vehiculoJson(id: r.ruta.split('/').last)));
      await repositorio.refrescar('v1');
      await repositorio.refrescar('viejo');
      http.requests.clear();

      await repositorio.precargarFaltantes();

      expect(http.requests.map((r) => r.ruta), ['/vehiculos/v2']);
      expect(await local('v2'), isNotNull);
      expect(await local('viejo'), isNull);
    },
  );

  test('precargarFaltantes corta al quedarse sin conexión', () async {
    await guiasCon(['v1', 'v2']);
    crear(sinRed);

    await repositorio.precargarFaltantes();

    expect(http.requests, hasLength(1));
  });
}
