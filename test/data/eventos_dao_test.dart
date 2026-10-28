import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/local/daos/eventos_dao.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/models/enums_guia.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late EventosDao dao;

  setUp(() {
    db = createTestDatabase();
    dao = db.eventosDao;
  });
  tearDown(() => db.close());

  Future<List<String>> ids(String guiaId) async => [
    for (final f in await dao.observarEventos(guiaId).first) f.evento.id,
  ];

  Future<FilaEvento> leer(String id) =>
      (db.select(db.eventos)..where((e) => e.id.equals(id))).getSingle();

  group('cola', () {
    test('se envía en el orden de registro, no por timestamp', () async {
      // El reloj del dispositivo retrocedió entre un registro y otro.
      await dao.insertar(
        filaEvento('a', timestamp: DateTime.utc(2026, 10, 16, 16)),
        [],
      );
      await dao.insertar(
        filaEvento('b', timestamp: DateTime.utc(2026, 10, 16, 15)),
        [],
      );

      expect((await dao.siguientePendiente('g1'))!.evento.id, 'a');
      await dao.marcarEnviado('a');
      expect((await dao.siguientePendiente('g1'))!.evento.id, 'b');
      // Se muestran por timestamp, como los devuelve el backend.
      expect(await ids('g1'), ['b', 'a']);
    });

    test(
      'las fotos salen en orden y se liberan al sacarlo de la cola',
      () async {
        await dao.insertar(filaEvento('a', tipo: TipoEvento.incidente), [
          'eventos/a/0.jpg',
          'eventos/a/1.jpg',
        ]);

        expect((await dao.siguientePendiente('g1'))!.fotos, [
          'eventos/a/0.jpg',
          'eventos/a/1.jpg',
        ]);
        expect((await dao.observarEventos('g1').first).single.fotosLocales, 2);

        final liberadas = await dao.marcarRechazado('a', 'VIAJE_FINALIZADO');
        expect(liberadas, hasLength(2));
        final fila = await leer('a');
        expect(fila.estadoEnvio, EstadoEnvioEvento.rechazado);
        expect(fila.codigoRechazo, 'VIAJE_FINALIZADO');
        expect(fila.cantidadFotos, 2);
        expect(await dao.rutasEnUso(), isEmpty);
        expect(await dao.siguientePendiente('g1'), isNull);
      },
    );

    test(
      'guiasConPendientes empieza por la del pendiente más antiguo',
      () async {
        await dao.insertar(filaEvento('a', guiaId: 'g2'), []);
        await dao.insertar(filaEvento('b', guiaId: 'g1'), []);
        await dao.insertar(filaEvento('c', guiaId: 'g2'), []);

        expect(await dao.guiasConPendientes(), ['g2', 'g1']);
      },
    );

    test('cuenta pendientes y rechazados como no enviados', () async {
      await dao.insertar(filaEvento('a'), []);
      await dao.insertar(filaEvento('b'), []);
      await dao.insertar(filaEvento('c'), []);
      await dao.marcarEnviado('a');
      await dao.marcarRechazado('b', null);

      expect(await dao.contarNoEnviados(), 2);
    });
  });

  group('reemplazarEnviados', () {
    test('cambia los enviados y deja los pendientes y rechazados', () async {
      await dao.insertar(filaEvento('viejo'), []);
      await dao.marcarEnviado('viejo');
      await dao.insertar(filaEvento('pendiente'), []);
      await dao.insertar(filaEvento('rechazado'), []);
      await dao.marcarRechazado('rechazado', null);
      await dao.insertar(filaEvento('otra', guiaId: 'g2'), []);
      await dao.marcarEnviado('otra');

      await dao.reemplazarEnviados('g1', [
        filaEvento('nuevo', estado: EstadoEnvioEvento.enviado),
      ]);

      expect(
        await ids('g1'),
        unorderedEquals(['nuevo', 'pendiente', 'rechazado']),
      );
      expect(await ids('g2'), ['otra']);
    });

    test('un pendiente que el backend ya tiene pasa a enviado', () async {
      await dao.insertar(filaEvento('a', tipo: TipoEvento.incidente), [
        'eventos/a/0.jpg',
      ]);

      final liberadas = await dao.reemplazarEnviados('g1', [
        filaEvento(
          'a',
          tipo: TipoEvento.incidente,
          estado: EstadoEnvioEvento.enviado,
        ).copyWith(cantidadFotos: const Value(1)),
      ]);

      expect(liberadas, ['eventos/a/0.jpg']);
      expect((await leer('a')).estadoEnvio, EstadoEnvioEvento.enviado);
      expect(await dao.siguientePendiente('g1'), isNull);
    });
  });

  test('descartarRechazado solo borra rechazados', () async {
    await dao.insertar(filaEvento('a'), []);
    await dao.insertar(filaEvento('b'), []);
    await dao.marcarRechazado('b', null);

    await dao.descartarRechazado('a');
    await dao.descartarRechazado('b');

    expect(await ids('g1'), ['a']);
  });

  group('guías', () {
    GuiasCompanion guia(String id, EstadoGuia estado) => GuiasCompanion.insert(
      id: id,
      empresaId: 'e1',
      rubroCliente: Rubro.alimentos,
      tipoCarga: TipoCarga.general,
      pesoCarga: 1000,
      fecha: '2026-10-20',
      origen: 'Montevideo',
      destino: 'Salto',
      latitudOrigen: 0,
      longitudOrigen: 0,
      latitudDestino: 0,
      longitudDestino: 0,
      estado: estado,
      creado: DateTime.utc(2026, 10, 1),
    );
    final ahora = DateTime.utc(2026, 10, 17);
    // Las finalizadas y no realizadas de antes se conservan.
    const desde = '2026-09-17';

    test('informan inicio y fin locales que no fueron rechazados', () async {
      await db.guiasDao.reconciliar(
        [guia('g1', EstadoGuia.pendiente), guia('g2', EstadoGuia.pendiente)],
        desde: desde,
        ahora: ahora,
      );
      await dao.insertar(filaEvento('i1', tipo: TipoEvento.inicio), []);
      await dao.insertar(filaEvento('f1', tipo: TipoEvento.fin), []);
      await dao.insertar(
        filaEvento('i2', guiaId: 'g2', tipo: TipoEvento.inicio),
        [],
      );
      await dao.marcarRechazado('i2', 'GUIA_INCOMPLETA');

      final g1 = (await db.guiasDao.observarGuia('g1').first)!;
      expect((g1.conInicio, g1.conFin), (true, true));
      final g2 = (await db.guiasDao.observarGuia('g2').first)!;
      expect((g2.conInicio, g2.conFin), (false, false));
    });

    test('las iniciadas localmente se ordenan como en curso', () async {
      await db.guiasDao.reconciliar(
        [guia('a', EstadoGuia.pendiente), guia('b', EstadoGuia.pendiente)],
        desde: desde,
        ahora: ahora,
      );
      await dao.insertar(
        filaEvento('i', guiaId: 'b', tipo: TipoEvento.inicio),
        [],
      );

      final guias = await db.guiasDao.observarGuias().first;
      expect(guias.map((g) => g.guia.id), ['b', 'a']);
    });

    test('reconciliar conserva las que tienen eventos sin enviar', () async {
      await db.guiasDao.reconciliar(
        [
          guia('pendiente', EstadoGuia.enCurso),
          guia('rechazado', EstadoGuia.enCurso),
          guia('enviado', EstadoGuia.enCurso),
        ],
        desde: desde,
        ahora: ahora,
      );
      await dao.insertar(filaEvento('a', guiaId: 'pendiente'), []);
      await dao.insertar(filaEvento('b', guiaId: 'rechazado'), []);
      await dao.marcarRechazado('b', null);
      await dao.insertar(filaEvento('c', guiaId: 'enviado'), []);
      await dao.marcarEnviado('c');

      await db.guiasDao.reconciliar([], desde: desde, ahora: ahora);

      final guias = await db.guiasDao.observarGuias().first;
      expect(
        guias.map((g) => g.guia.id),
        unorderedEquals(['pendiente', 'rechazado']),
      );
    });
  });

  group('borrarTodo', () {
    test('sin chofer borra todos los eventos', () async {
      await dao.insertar(filaEvento('a'), ['eventos/a/0.jpg']);

      await db.borrarTodo();

      expect(await ids('g1'), isEmpty);
      expect(await dao.rutasEnUso(), isEmpty);
    });

    test('conserva solo los eventos del chofer indicado', () async {
      await dao.insertar(filaEvento('mio'), ['eventos/mio/0.jpg']);
      await dao.insertar(filaEvento('ajeno', choferCi: '999'), [
        'eventos/ajeno/0.jpg',
      ]);

      await db.borrarTodo(conservarEventosDe: '12345678');

      expect(await ids('g1'), ['mio']);
      expect(await dao.rutasEnUso(), {'eventos/mio/0.jpg'});
    });
  });
}
