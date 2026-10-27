import 'dart:convert';
import 'dart:io';

import 'package:carga_uy/data/services/local/almacen_fotos_eventos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/data/services/sincronizacion/sincronizador_eventos.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late Directory soporte;
  late AlmacenFotosEventos fotos;
  late AdaptadorHttpFalso http;
  late SincronizadorEventos sincronizador;
  late (int, Object?) Function(RequestFalso) responder;
  late bool puedeEnviar;
  late int envios;

  (int, Object?) creado(RequestFalso r) => (201, eventoJson());

  setUp(() async {
    db = createTestDatabase();
    soporte = await Directory.systemTemp.createTemp('soporte');
    fotos = AlmacenFotosEventos(directorioBase: () async => soporte);
    http = AdaptadorHttpFalso((r) => responder(r));
    responder = creado;
    puedeEnviar = true;
    envios = 0;
    sincronizador = SincronizadorEventos(
      dao: db.eventosDao,
      api: ApiClient(
        dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
          ..httpClientAdapter = http,
      ),
      fotos: fotos,
      puedeEnviar: () => puedeEnviar,
      alEnviar: () async => envios++,
      // Los reintentos no se disparan solos durante el test.
      esperaInicial: const Duration(hours: 1),
    );
  });
  tearDown(() async {
    sincronizador.cerrar();
    await db.close();
    await soporte.delete(recursive: true);
  });

  Future<FilaEvento> leer(String id) =>
      (db.select(db.eventos)..where((e) => e.id.equals(id))).getSingle();

  /// Registra un incidente con [cantidad] fotos reales en el almacén.
  Future<List<String>> conFotos(String id, int cantidad) async {
    final temporales = <String>[];
    for (var i = 0; i < cantidad; i++) {
      final f = File('${soporte.path}/tmp$i.jpg');
      await f.writeAsBytes([0xff, 0xd8, i]);
      temporales.add(f.path);
    }
    final rutas = await fotos.guardar(id, temporales);
    await db.eventosDao.insertar(
      filaEvento(
        id,
        tipo: TipoEvento.incidente,
      ).copyWith(descripcion: const Value('Pinchadura')),
      rutas,
    );
    return rutas;
  }

  test('envía el evento como JSON y lo marca enviado', () async {
    await db.eventosDao.insertar(filaEvento('a'), []);

    await sincronizador.solicitar();

    final request = http.requests.single;
    expect(request.metodo, 'POST');
    expect(request.ruta, '/guias/g1/eventos');
    expect(request.cuerpo, {
      'tipo': 'CARGA',
      'id': 'a',
      'timestamp': '2026-10-16T15:00:00.000Z',
      'peso': 1000.0,
    });
    expect((await leer('a')).estadoEnvio, EstadoEnvioEvento.enviado);
    expect(envios, 1);
  });

  test('envía la ubicación si el evento la tiene', () async {
    await db.eventosDao.insertar(
      filaEvento('a')
          .copyWith(latitud: const Value(-34.9), longitud: const Value(-56.2)),
      [],
    );

    await sincronizador.solicitar();

    expect((http.requests.single.cuerpo! as Map)['ubicacion'], {
      'latitud': -34.9,
      'longitud': -56.2,
    });
  });

  test('un incidente con fotos va como multipart y las borra', () async {
    final rutas = await conFotos('a', 2);

    await sincronizador.solicitar();

    final cuerpo = http.requests.single.cuerpo! as FormData;
    final evento = cuerpo.fields.single;
    expect(evento.key, 'evento');
    expect(jsonDecode(evento.value), {
      'tipo': 'INCIDENTE',
      'id': 'a',
      'timestamp': '2026-10-16T15:00:00.000Z',
      'descripcion': 'Pinchadura',
    });
    expect(cuerpo.files.map((f) => f.key), ['archivos', 'archivos']);
    expect((await leer('a')).cantidadFotos, 2);
    for (final ruta in await fotos.rutasAbsolutas(rutas)) {
      expect(File(ruta).existsSync(), isFalse);
    }
  });

  test('si falta una foto envía el incidente sin ella', () async {
    final rutas = await conFotos('a', 2);
    await File((await fotos.rutasAbsolutas(rutas)).first).delete();

    await sincronizador.solicitar();

    expect((http.requests.single.cuerpo! as FormData).files, hasLength(1));
    expect((await leer('a')).estadoEnvio, EstadoEnvioEvento.enviado);
  });

  test('un 4xx lo rechaza y sigue con el siguiente de la guía', () async {
    await db.eventosDao.insertar(filaEvento('a'), []);
    await db.eventosDao.insertar(filaEvento('b'), []);
    responder = (r) => switch (r.cuerpo) {
      {'id': 'a'} => (409, errorJson(409, 'VIAJE_FINALIZADO')),
      _ => creado(r),
    };

    await sincronizador.solicitar();

    final a = await leer('a');
    expect(a.estadoEnvio, EstadoEnvioEvento.rechazado);
    expect(a.codigoRechazo, 'VIAJE_FINALIZADO');
    expect((await leer('b')).estadoEnvio, EstadoEnvioEvento.enviado);
  });

  for (final (nombre, falla)
      in <(String, (int, Object?) Function(RequestFalso))>[
        ('un 5xx', (_) => (503, null)),
        ('un 429', (_) => (429, null)),
        (
          'sin red',
          (_) => throw DioException.connectionError(
            requestOptions: RequestOptions(),
            reason: 'sin red',
          ),
        ),
      ]) {
    test('con $nombre traba la guía pero sigue con las demás', () async {
      await db.eventosDao.insertar(filaEvento('a'), []);
      await db.eventosDao.insertar(filaEvento('b'), []);
      await db.eventosDao.insertar(filaEvento('c', guiaId: 'g2'), []);
      responder = (r) => r.ruta == '/guias/g1/eventos' ? falla(r) : creado(r);

      await sincronizador.solicitar();

      final a = await leer('a');
      expect(a.estadoEnvio, EstadoEnvioEvento.pendiente);
      expect(a.intentos, 1);
      // `b` ni se intentó: va después de `a`.
      expect(
        http.requests.where((r) => r.ruta == '/guias/g1/eventos'),
        hasLength(1),
      );
      expect((await leer('b')).estadoEnvio, EstadoEnvioEvento.pendiente);
      expect((await leer('c')).estadoEnvio, EstadoEnvioEvento.enviado);
    });
  }

  test('un 401 corta el envío y conserva el evento', () async {
    await db.eventosDao.insertar(filaEvento('a'), []);
    await db.eventosDao.insertar(filaEvento('b', guiaId: 'g2'), []);
    responder = (_) => (401, errorJson(401, 'NO_AUTENTICADO'));

    await sincronizador.solicitar();

    expect(http.requests, hasLength(1));
    expect((await leer('a')).estadoEnvio, EstadoEnvioEvento.pendiente);
    expect((await leer('b')).estadoEnvio, EstadoEnvioEvento.pendiente);
  });

  test('sin sesión vigente no envía nada', () async {
    await db.eventosDao.insertar(filaEvento('a'), []);
    puedeEnviar = false;

    await sincronizador.solicitar();

    expect(http.requests, isEmpty);
    expect(envios, 0);
  });

  test('un pedido durante un envío hace otra pasada al terminar', () async {
    await db.eventosDao.insertar(filaEvento('a'), []);
    final primero = sincronizador.solicitar();
    await db.eventosDao.insertar(filaEvento('b'), []);
    final segundo = sincronizador.solicitar();

    await Future.wait([primero, segundo]);

    expect((await leer('b')).estadoEnvio, EstadoEnvioEvento.enviado);
  });
}
