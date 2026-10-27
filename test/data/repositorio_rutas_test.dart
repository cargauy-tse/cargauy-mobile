import 'package:carga_uy/data/repositories/repositorio_guias.dart';
import 'package:carga_uy/data/repositories/repositorio_rutas.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/coordenada.dart';
import 'package:carga_uy/domain/models/error_sincronizacion.dart';
import 'package:carga_uy/domain/models/ruta_guia.dart';
import 'package:carga_uy/utils/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late AdaptadorHttpFalso http;
  late RepositorioRutas repositorio;

  ApiClient api((int, Object?) Function(RequestFalso) responder) {
    http = AdaptadorHttpFalso(responder);
    return ApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
        ..httpClientAdapter = http,
    );
  }

  void crear((int, Object?) Function(RequestFalso) responder) =>
      repositorio = RepositorioRutas(dao: db.rutasGuiaDao, api: api(responder));

  /// Guarda guías locales con esos ids.
  Future<void> guias(List<String> ids) async {
    final repositorioGuias = RepositorioGuias(
      dao: db.guiasDao,
      api: api(
        (_) => (200, paginaJson([for (final id in ids) guiaJson(id: id)])),
      ),
    );
    expect(await repositorioGuias.refrescar(), isA<Ok<void>>());
  }

  (int, Object?) sinRed(RequestFalso _) => throw DioException.connectionError(
    requestOptions: RequestOptions(),
    reason: 'sin red',
  );

  Future<EstadoRuta> local(String guiaId) =>
      repositorio.observarRuta(guiaId).first;

  TipoErrorSincronizacion? tipoDeError(Result<void> resultado) =>
      switch (resultado) {
        Error(:final ErrorSincronizacion error) => error.tipo,
        _ => null,
      };

  setUp(() => db = createTestDatabase());
  tearDown(() => db.close());

  test('sin pedirla no está en caché', () async {
    crear(sinRed);
    expect(await local('g1'), const EstadoRuta.noCacheada());
  });

  test('refrescar trae la ruta, la guarda y la decodifica', () async {
    crear((_) => (200, rutaJson()));

    expect(await repositorio.refrescar('g1'), isA<Ok<void>>());

    expect(http.requests.single.ruta, '/guias/g1/ruta');
    expect(
      await local('g1'),
      const EstadoRuta.disponible(
        RutaGuia(
          puntos: [
            Coordenada(latitud: -34.9, longitud: -56.2),
            Coordenada(latitud: -32.8, longitud: -56.5),
            Coordenada(latitud: -31.4, longitud: -57.9),
          ],
          distanciaKm: 496.812,
          duracion: Duration(hours: 6),
        ),
      ),
    );
  });

  test('sin ruta en el backend guarda que no tiene', () async {
    crear((_) => (404, errorJson(404, 'RUTA_NO_ENCONTRADA')));

    expect(await repositorio.refrescar('g1'), isA<Ok<void>>());

    expect(await local('g1'), const EstadoRuta.sinRuta());
  });

  test('si la guía deja de tener ruta, la borra', () async {
    crear((_) => (200, rutaJson()));
    await repositorio.refrescar('g1');
    crear((_) => (404, errorJson(404, 'RUTA_NO_ENCONTRADA')));

    await repositorio.refrescar('g1');

    expect(await local('g1'), const EstadoRuta.sinRuta());
  });

  test('guía no encontrada es un error y conserva la local', () async {
    crear((_) => (200, rutaJson()));
    await repositorio.refrescar('g1');
    crear((_) => (404, errorJson(404, 'GUIA_NO_ENCONTRADA')));

    final resultado = await repositorio.refrescar('g1');

    expect(tipoDeError(resultado), TipoErrorSincronizacion.desconocido);
    expect(await local('g1'), isA<RutaDisponible>());
  });

  test('sin conexión devuelve el error y conserva la local', () async {
    crear((_) => (200, rutaJson()));
    await repositorio.refrescar('g1');
    crear(sinRed);

    final resultado = await repositorio.refrescar('g1');

    expect(tipoDeError(resultado), TipoErrorSincronizacion.sinConexion);
    expect(await local('g1'), isA<RutaDisponible>());
  });

  test('una respuesta con otra forma es un error', () async {
    crear((_) => (200, {'polilinea': 1}));

    final resultado = await repositorio.refrescar('g1');

    expect(tipoDeError(resultado), TipoErrorSincronizacion.desconocido);
    expect(await local('g1'), const EstadoRuta.noCacheada());
  });

  test('una polilínea inválida se trata como sin ruta', () async {
    crear((_) => (200, rutaJson(polilinea: '_p~iF')));

    await repositorio.refrescar('g1');

    expect(await local('g1'), const EstadoRuta.sinRuta());
  });

  test('las llamadas concurrentes comparten el request', () async {
    crear((_) => (200, rutaJson()));

    await Future.wait([
      repositorio.refrescar('g1'),
      repositorio.refrescar('g1'),
    ]);

    expect(http.requests, hasLength(1));
  });

  test(
    'precargarFaltantes trae solo las que faltan y borra las que sobran',
    () async {
      await guias(['g1', 'g2', 'g3']);
      crear(
        (r) => r.ruta == '/guias/g3/ruta'
            ? (404, errorJson(404, 'RUTA_NO_ENCONTRADA'))
            : (200, rutaJson()),
      );
      await repositorio.refrescar('g1');
      await repositorio.refrescar('vieja');
      http.requests.clear();

      await repositorio.precargarFaltantes();

      expect(http.requests.map((r) => r.ruta), [
        '/guias/g2/ruta',
        '/guias/g3/ruta',
      ]);
      expect(await local('g2'), isA<RutaDisponible>());
      expect(await local('vieja'), const EstadoRuta.noCacheada());

      // Las que no tienen ruta tampoco se vuelven a pedir.
      http.requests.clear();
      await repositorio.precargarFaltantes();
      expect(http.requests, isEmpty);
    },
  );

  test('precargarFaltantes corta al quedarse sin conexión', () async {
    await guias(['g1', 'g2']);
    crear(sinRed);

    await repositorio.precargarFaltantes();

    expect(http.requests, hasLength(1));
  });
}
