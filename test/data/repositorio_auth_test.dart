import 'package:carga_uy/data/repositories/repositorio_auth.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/secure/models/sesion_guardada.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/enums_guia.dart';
import 'package:carga_uy/domain/models/error_autenticacion.dart';
import 'package:carga_uy/domain/models/sesion.dart';
import 'package:carga_uy/utils/pkce.dart';
import 'package:carga_uy/utils/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AlmacenamientoSeguroFalso almacenamiento;
  late AdaptadorHttpFalso http;
  late RepositorioAuth repositorio;
  late AppDatabase baseDeDatos;

  RepositorioAuth crear({
    required (int, Object?) Function(RequestFalso) responder,
    Uri? retorno,
    SesionGuardada? guardada,
    NavegadorAuthFalso? navegador,
  }) {
    almacenamiento = AlmacenamientoSeguroFalso(guardada);
    baseDeDatos = createTestDatabase();
    addTearDown(baseDeDatos.close);
    http = AdaptadorHttpFalso(responder);
    late final RepositorioAuth repo;
    final api = ApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
        ..httpClientAdapter = http,
      obtenerToken: () => repo.token,
      alRecibirNoAutorizado: () => repo.cerrarSesion(),
    );
    repo = RepositorioAuth(
      almacenamiento: almacenamiento,
      baseDeDatos: baseDeDatos,
      api: () => api,
      navegador: navegador ?? NavegadorAuthFalso(retorno),
      ahora: () => DateTime.utc(2026, 10, 16),
    );
    return repositorio = repo;
  }

  TipoErrorAutenticacion? tipoDeError(Result<Sesion> resultado) =>
      switch (resultado) {
        Error(:final ErrorAutenticacion error) => error.tipo,
        _ => null,
      };

  group('iniciarSesion', () {
    test('canjea el ticket con el verifier y guarda la sesión', () async {
      final navegador = NavegadorAuthFalso(
        Uri.parse('cargauy://auth#ticket=abc%2B1'),
      );
      crear(
        navegador: navegador,
        responder: (_) => (200, sesionJson(token: 'jwt')),
      );
      final cambios = <bool>[];
      repositorio.cambiosAutenticacion.listen(cambios.add);

      final resultado = await repositorio.iniciarSesion();

      expect(resultado, isA<Ok<Sesion>>());
      expect(repositorio.estaAutenticado, isTrue);
      expect(repositorio.token, 'jwt');
      expect(almacenamiento.sesion?.token, 'jwt');
      expect(repositorio.sesionActual?.nombre, 'Ana');

      final url = navegador.urlAbierta!;
      expect(url.path, '/api/auth/gubuy/login');
      expect(url.query, contains('returnTo=cargauy%3A%2F%2Fauth'));
      expect(url.queryParameters['rol'], 'CHOFER');

      final canje = http.requests.single;
      expect(canje.ruta, '/auth/gubuy/canje');
      expect(canje.headers.containsKey('Authorization'), isFalse);
      final cuerpo = canje.cuerpo! as Map<String, dynamic>;
      expect(cuerpo['ticket'], 'abc+1');
      expect(
        calcularChallenge(cuerpo['verifier'] as String),
        url.queryParameters['challenge'],
      );

      await pumpEventQueue();
      expect(cambios, [true]);
    });

    test('cerrar el navegador es una cancelación silenciosa', () async {
      crear(retorno: null, responder: (_) => (500, null));

      final resultado = await repositorio.iniciarSesion();

      expect(tipoDeError(resultado), TipoErrorAutenticacion.cancelado);
      expect(http.requests, isEmpty);
    });

    test('mapea el código de #error', () async {
      final casos = {
        'GUBUY_CANCELADO': TipoErrorAutenticacion.rechazadoEnGubuy,
        'ROL_NO_ASIGNADO': TipoErrorAutenticacion.sinRolChofer,
        'MENOR_DE_EDAD': TipoErrorAutenticacion.menorDeEdad,
        'CODIGO_NUEVO': TipoErrorAutenticacion.desconocido,
      };
      for (final MapEntry(key: codigo, value: tipo) in casos.entries) {
        crear(
          retorno: Uri.parse('cargauy://auth#error=$codigo'),
          responder: (_) => (500, null),
        );

        final resultado = await repositorio.iniciarSesion();

        expect(tipoDeError(resultado), tipo, reason: codigo);
        expect(http.requests, isEmpty);
        expect(repositorio.estaAutenticado, isFalse);
      }
    });

    test('un canje rechazado no se reintenta', () async {
      crear(
        retorno: Uri.parse('cargauy://auth#ticket=abc'),
        responder: (_) => (401, errorJson(401, 'GUBUY_TICKET_INVALIDO')),
      );

      final resultado = await repositorio.iniciarSesion();

      expect(tipoDeError(resultado), TipoErrorAutenticacion.ticketInvalido);
      expect(http.requests, hasLength(1));
      expect(repositorio.estaAutenticado, isFalse);
      expect(almacenamiento.sesion, isNull);
    });
  });

  group('inicializar', () {
    test('sin sesión guardada queda sin autenticar', () async {
      crear(responder: (_) => (500, null));

      await repositorio.inicializar();

      expect(repositorio.estaAutenticado, isFalse);
      expect(http.requests, isEmpty);
    });

    test('restaura la sesión y la refresca con /auth/me', () async {
      crear(
        guardada: sesionGuardada(token: 'jwt'),
        responder: (_) => (200, {...sesionJson(), 'nombre': 'Ana María'}),
      );

      await repositorio.inicializar();
      expect(repositorio.estaAutenticado, isTrue);
      await pumpEventQueue();

      final me = http.requests.single;
      expect(me.ruta, '/auth/me');
      expect(me.headers['Authorization'], 'Bearer jwt');
      expect(repositorio.sesionActual?.nombre, 'Ana María');
      expect(almacenamiento.sesion?.token, 'jwt');
    });

    test('un 401 de /auth/me cierra la sesión', () async {
      crear(
        guardada: sesionGuardada(),
        responder: (_) => (401, errorJson(401, 'TOKEN_INVALIDO')),
      );
      final cambios = <bool>[];
      repositorio.cambiosAutenticacion.listen(cambios.add);

      await repositorio.inicializar();
      await pumpEventQueue();

      expect(repositorio.estaAutenticado, isFalse);
      expect(almacenamiento.sesion, isNull);
      expect(cambios, [false]);
    });

    test('sin conexión mantiene la sesión', () async {
      crear(
        guardada: sesionGuardada(),
        responder: (_) => throw DioException.connectionError(
          requestOptions: RequestOptions(),
          reason: 'sin red',
        ),
      );

      await repositorio.inicializar();
      await pumpEventQueue();

      expect(repositorio.estaAutenticado, isTrue);
      expect(almacenamiento.sesion, isNotNull);
    });

    test('descarta un token vencido', () async {
      crear(
        guardada: sesionGuardada(expiraEn: DateTime.utc(2026)),
        responder: (_) => (500, null),
      );

      await repositorio.inicializar();

      expect(repositorio.estaAutenticado, isFalse);
      expect(almacenamiento.sesion, isNull);
      expect(http.requests, isEmpty);
    });
  });

  test('cerrarSesion borra el token sin llamar al backend', () async {
    crear(guardada: sesionGuardada(), responder: (_) => (200, sesionJson()));
    await repositorio.inicializar();
    await pumpEventQueue();
    http.requests.clear();

    await repositorio.cerrarSesion();

    expect(repositorio.estaAutenticado, isFalse);
    expect(repositorio.token, isNull);
    expect(almacenamiento.sesion, isNull);
    expect(http.requests, isEmpty);
  });

  group('datos locales', () {
    Future<void> insertarEmpresa() => baseDeDatos
        .into(baseDeDatos.empresas)
        .insert(
          EmpresasCompanion.insert(
            id: 'e1',
            nombre: 'Transportes SA',
            numero: '1',
            rubro: Rubro.otro,
          ),
        );

    test('cerrarSesion los borra', () async {
      crear(guardada: sesionGuardada(), responder: (_) => (200, sesionJson()));
      await repositorio.inicializar();
      await insertarEmpresa();

      await repositorio.cerrarSesion();

      expect(await baseDeDatos.select(baseDeDatos.empresas).get(), isEmpty);
    });

    Future<void> insertarEvento(String id, {String ci = '12345678'}) =>
        baseDeDatos.eventosDao.insertar(filaEvento(id, choferCi: ci), []);

    Future<List<String>> eventos() async => [
      for (final e in await baseDeDatos.select(baseDeDatos.eventos).get()) e.id,
    ];

    test('cerrarSesion también borra los eventos sin enviar', () async {
      crear(guardada: sesionGuardada(), responder: (_) => (200, sesionJson()));
      await repositorio.inicializar();
      await insertarEvento('a');

      await repositorio.cerrarSesion();

      expect(await eventos(), isEmpty);
    });

    test('un cierre forzado conserva los eventos sin enviar', () async {
      crear(guardada: sesionGuardada(), responder: (_) => (200, sesionJson()));
      await repositorio.inicializar();
      await insertarEmpresa();
      await insertarEvento('a');

      await repositorio.cerrarSesion(forzado: true);

      expect(await baseDeDatos.select(baseDeDatos.empresas).get(), isEmpty);
      expect(await eventos(), ['a']);
    });

    test('iniciarSesion conserva los eventos del mismo chofer', () async {
      crear(
        retorno: Uri.parse('cargauy://auth#ticket=abc'),
        responder: (_) => (200, sesionJson(token: 'jwt')),
      );
      await insertarEvento('mio');
      await insertarEvento('ajeno', ci: '87654321');

      await repositorio.iniciarSesion();

      expect(await eventos(), ['mio']);
    });

    test('iniciarSesion borra los de una sesión anterior', () async {
      crear(
        retorno: Uri.parse('cargauy://auth#ticket=abc'),
        responder: (_) => (200, sesionJson(token: 'jwt')),
      );
      await insertarEmpresa();

      await repositorio.iniciarSesion();

      expect(await baseDeDatos.select(baseDeDatos.empresas).get(), isEmpty);
    });
  });
}
