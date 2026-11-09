import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/utils/traza.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';

void main() {
  late AdaptadorHttpFalso http;
  late int noAutorizados;

  ApiClient crear({String? token, required int estado}) {
    noAutorizados = 0;
    http = AdaptadorHttpFalso((_) => (estado, errorJson(estado, 'X')));
    return ApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
        ..httpClientAdapter = http,
      obtenerToken: () => token,
      alRecibirNoAutorizado: () => noAutorizados++,
    );
  }

  test('agrega el token como Bearer', () async {
    final api = crear(token: 'jwt', estado: 200);
    http = AdaptadorHttpFalso((_) => (200, sesionJson()));
    api.dio.httpClientAdapter = http;

    await api.obtenerSesion();

    expect(http.requests.single.headers['Authorization'], 'Bearer jwt');
  });

  test('un 401 con token avisa que la sesión no es válida', () async {
    final api = crear(token: 'jwt', estado: 401);

    await expectLater(api.obtenerSesion(), throwsA(isA<DioException>()));

    expect(noAutorizados, 1);
  });

  test('un 401 sin token no cierra ninguna sesión', () async {
    final api = crear(estado: 401);

    await expectLater(
      api.canjearTicket(ticket: 't', verifier: 'v'),
      throwsA(isA<DioException>()),
    );

    expect(noAutorizados, 0);
    expect(http.requests.single.headers.containsKey('Authorization'), isFalse);
  });

  test('otros errores no cierran la sesión', () async {
    final api = crear(token: 'jwt', estado: 500);

    await expectLater(api.obtenerSesion(), throwsA(isA<DioException>()));

    expect(noAutorizados, 0);
  });

  test('manda la traza de la operación en curso en traceparent', () async {
    final api = crear(token: 'jwt', estado: 200);
    http = AdaptadorHttpFalso((_) => (200, sesionJson()));
    api.dio.httpClientAdapter = http;
    final traza = Traza.nueva();

    await traza.ejecutar(api.obtenerSesion);

    expect(http.requests.single.headers['traceparent'], traza.traceparent);
  });

  test('sin operación en curso manda una traza nueva', () async {
    final api = crear(token: 'jwt', estado: 200);
    http = AdaptadorHttpFalso((_) => (200, sesionJson()));
    api.dio.httpClientAdapter = http;

    await api.obtenerSesion();

    expect(
      http.requests.single.headers['traceparent'],
      matches(RegExp(r'^00-[0-9a-f]{32}-[0-9a-f]{16}-01$')),
    );
  });
}
