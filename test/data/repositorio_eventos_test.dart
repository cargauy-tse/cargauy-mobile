import 'dart:io';

import 'package:carga_uy/data/repositories/repositorio_eventos.dart';
import 'package:carga_uy/data/services/local/almacen_fotos_eventos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/coordenada.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/models/error_evento.dart';
import 'package:carga_uy/utils/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late Directory soporte;
  late RepositorioEventos repositorio;
  late (int, Object?) Function(RequestFalso) responder;
  String? ci;
  late int solicitudes;
  Coordenada? ubicacion;

  setUp(() async {
    db = createTestDatabase();
    soporte = await Directory.systemTemp.createTemp('soporte');
    ci = '12345678';
    solicitudes = 0;
    ubicacion = null;
    repositorio = RepositorioEventos(
      dao: db.eventosDao,
      api: ApiClient(
        dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
          ..httpClientAdapter = AdaptadorHttpFalso((r) => responder(r)),
      ),
      fotos: AlmacenFotosEventos(directorioBase: () async => soporte),
      ubicacion: () async => ubicacion,
      ciActual: () => ci,
      alRegistrar: () => solicitudes++,
      ahora: () => DateTime(2026, 10, 18, 11, 30),
      nuevoId: () => 'uuid-1',
    );
  });
  tearDown(() async {
    await db.close();
    await soporte.delete(recursive: true);
  });

  group('registrar', () {
    test('guarda el evento pendiente con copia de las fotos', () async {
      final temporal = File('${soporte.path}/picker.jpg');
      await temporal.writeAsBytes([1, 2, 3]);

      final resultado = await repositorio.registrar(
        guiaId: 'g1',
        tipo: TipoEvento.incidente,
        descripcion: 'Pinchadura',
        fotos: [temporal.path],
      );

      expect(resultado, isA<Ok<void>>());
      final evento = (await repositorio.observarEventos('g1').first).single;
      expect(evento.id, 'uuid-1');
      expect(evento.tipo, TipoEvento.incidente);
      expect(evento.descripcion, 'Pinchadura');
      expect(evento.estadoEnvio, EstadoEnvioEvento.pendiente);
      expect(evento.cantidadFotos, 1);
      expect(evento.timestamp, DateTime(2026, 10, 18, 11, 30));
      expect(File('${soporte.path}/eventos/uuid-1/0.jpg').readAsBytesSync(), [
        1,
        2,
        3,
      ]);
      expect(solicitudes, 1);
    });

    test('guarda la ubicación del dispositivo', () async {
      ubicacion = const Coordenada(latitud: -34.9, longitud: -56.2);

      await repositorio.registrar(guiaId: 'g1', tipo: TipoEvento.inicio);

      final evento = (await repositorio.observarEventos('g1').first).single;
      expect(evento.ubicacion, ubicacion);
    });

    test('sin ubicación guarda el evento igual', () async {
      final resultado = await repositorio.registrar(
        guiaId: 'g1',
        tipo: TipoEvento.inicio,
      );

      expect(resultado, isA<Ok<void>>());
      final evento = (await repositorio.observarEventos('g1').first).single;
      expect(evento.ubicacion, isNull);
      expect(solicitudes, 1);
    });

    test('sin sesión no guarda nada', () async {
      ci = null;

      final resultado = await repositorio.registrar(
        guiaId: 'g1',
        tipo: TipoEvento.inicio,
      );

      expect(resultado, isA<Error<void>>());
      expect((resultado as Error).error, isA<ErrorRegistroEvento>());
      expect(await repositorio.observarEventos('g1').first, isEmpty);
      expect(solicitudes, 0);
    });
  });

  test('refrescar guarda los del backend y conserva los pendientes', () async {
    await db.eventosDao.insertar(filaEvento('local'), []);
    responder = (_) => (
      200,
      [
        eventoJson(
          id: 'inicio',
          tipo: 'INICIO',
          peso: null,
          ubicacion: {'latitud': -34.9, 'longitud': -56.2},
        ),
        eventoJson(
          id: 'incidente',
          tipo: 'INCIDENTE',
          peso: null,
          descripcion: 'Pinchadura',
          archivos: [
            {'nombre': 'a.jpg', 'url': 'https://x/a'},
            {'nombre': 'b.jpg', 'url': 'https://x/b'},
          ],
        ),
        eventoJson(id: 'raro', tipo: 'OTRO'),
      ],
    );

    expect(await repositorio.refrescar('g1'), isA<Ok<void>>());

    final eventos = await repositorio.observarEventos('g1').first;
    expect(
      eventos.map((e) => (e.id, e.estadoEnvio)),
      unorderedEquals([
        ('inicio', EstadoEnvioEvento.enviado),
        ('incidente', EstadoEnvioEvento.enviado),
        ('local', EstadoEnvioEvento.pendiente),
      ]),
    );
    expect(eventos.firstWhere((e) => e.id == 'incidente').cantidadFotos, 2);
    expect(
      eventos.firstWhere((e) => e.id == 'inicio').ubicacion,
      const Coordenada(latitud: -34.9, longitud: -56.2),
    );
    expect(eventos.firstWhere((e) => e.id == 'incidente').ubicacion, isNull);
  });

  test('un rechazado expone el motivo', () async {
    await db.eventosDao.insertar(filaEvento('a'), []);
    await db.eventosDao.marcarRechazado('a', 'FECHA_EVENTO_FUTURA');

    final evento = (await repositorio.observarEventos('g1').first).single;
    expect(evento.rechazo, TipoRechazoEvento.fechaFutura);
  });
}
