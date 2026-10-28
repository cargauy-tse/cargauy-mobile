import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/local/daos/guias_dao.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/models/enums_guia.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late GuiasDao dao;
  final ahora = DateTime.utc(2026, 10, 17, 12);
  // Las finalizadas y no realizadas de antes se conservan.
  const desde = '2026-09-17';

  setUp(() {
    db = createTestDatabase();
    dao = db.guiasDao;
  });
  tearDown(() => db.close());

  GuiasCompanion fila(
    String id, {
    String empresaId = 'e1',
    String fecha = '2026-10-20',
    EstadoGuia estado = EstadoGuia.pendiente,
    String origen = 'Montevideo',
    String? vehiculoId,
  }) => GuiasCompanion.insert(
    id: id,
    empresaId: empresaId,
    rubroCliente: Rubro.alimentos,
    tipoCarga: TipoCarga.general,
    pesoCarga: 1000,
    fecha: fecha,
    origen: origen,
    destino: 'Salto',
    latitudOrigen: 0,
    longitudOrigen: 0,
    latitudDestino: 0,
    longitudDestino: 0,
    estado: estado,
    vehiculoId: Value(vehiculoId),
    choferId: const Value(null),
    creado: ahora,
  );

  Future<List<String>> ids({String? empresaId}) async => [
    for (final f in await dao.observarGuias(empresaId: empresaId).first)
      f.guia.id,
  ];

  group('reconciliar', () {
    test('inserta, actualiza y borra las que faltan', () async {
      await dao.reconciliar([fila('a'), fila('b')], desde: desde, ahora: ahora);
      await dao.reconciliar(
        [fila('b', origen: 'Paysandú'), fila('c')],
        desde: desde,
        ahora: ahora,
      );

      final filas = await dao.observarGuias().first;
      expect(filas.map((f) => f.guia.id), unorderedEquals(['b', 'c']));
      expect(filas.firstWhere((f) => f.guia.id == 'b').guia.origen, 'Paysandú');
    });

    test('una lista vacía borra todas', () async {
      await dao.reconciliar([fila('a')], desde: desde, ahora: ahora);
      await dao.reconciliar([], desde: desde, ahora: ahora);

      expect(await ids(), isEmpty);
    });

    test('no borra las de conservar', () async {
      await dao.reconciliar([fila('a'), fila('b')], desde: desde, ahora: ahora);
      await dao.reconciliar(
        [fila('b')],
        conservar: {'a'},
        desde: desde,
        ahora: ahora,
      );

      expect(await ids(), unorderedEquals(['a', 'b']));
    });

    test(
      'conserva las finalizadas y no realizadas de antes de desde',
      () async {
        await dao.reconciliar(
          [
            fila(
              'fin-vieja',
              fecha: '2026-09-01',
              estado: EstadoGuia.finalizada,
            ),
            fila(
              'nr-vieja',
              fecha: '2026-09-01',
              estado: EstadoGuia.noRealizada,
            ),
            fila(
              'fin-nueva',
              fecha: '2026-10-01',
              estado: EstadoGuia.finalizada,
            ),
            fila('pendiente-vieja', fecha: '2026-09-01'),
          ],
          desde: desde,
          ahora: ahora,
        );

        await dao.reconciliar([], desde: desde, ahora: ahora);

        final todas = [
          ...await ids(),
          for (final f in await dao.observarGuias(historicas: true).first)
            f.guia.id,
        ];
        expect(todas, unorderedEquals(['fin-vieja', 'nr-vieja']));
      },
    );

    test('registra la última sincronización', () async {
      expect(await dao.observarUltimaSincronizacion().first, isNull);

      await dao.reconciliar([], desde: desde, ahora: ahora);

      expect((await dao.observarUltimaSincronizacion().first)?.toUtc(), ahora);
    });
  });

  test('ordena primero las en curso y después por fecha', () async {
    await dao.reconciliar(
      [
        fila('tarde', fecha: '2026-10-25'),
        fila('pronto', fecha: '2026-10-18'),
        fila('en-curso', fecha: '2026-10-30', estado: EstadoGuia.enCurso),
      ],
      desde: desde,
      ahora: ahora,
    );

    expect(await ids(), ['en-curso', 'pronto', 'tarde']);
  });

  test('filtra por empresa y trae su nombre si está en caché', () async {
    await db
        .into(db.empresas)
        .insert(
          EmpresasCompanion.insert(
            id: 'e1',
            nombre: 'Transportes SA',
            numero: '1',
            rubro: Rubro.alimentos,
          ),
        );
    await dao.reconciliar(
      [fila('a', empresaId: 'e1'), fila('b', empresaId: 'e2')],
      desde: desde,
      ahora: ahora,
    );

    final todas = await dao.observarGuias().first;
    expect(
      {for (final f in todas) f.guia.id: f.empresaNombre},
      {'a': 'Transportes SA', 'b': null},
    );
    expect(await ids(empresaId: 'e2'), ['b']);
  });

  test('cuenta las guías de cada empresa', () async {
    await dao.reconciliar(
      [
        fila('a', empresaId: 'e1'),
        fila('b', empresaId: 'e1'),
        fila('c', empresaId: 'e2'),
      ],
      desde: desde,
      ahora: ahora,
    );

    expect(await dao.observarCantidadPorEmpresa().first, {'e1': 2, 'e2': 1});
  });

  test('separa las vigentes del historial por el estado efectivo', () async {
    await dao.reconciliar(
      [
        fila('pendiente'),
        fila('finalizada', fecha: '2026-10-01', estado: EstadoGuia.finalizada),
        fila(
          'no-realizada',
          fecha: '2026-10-05',
          estado: EstadoGuia.noRealizada,
        ),
        fila('iniciada', estado: EstadoGuia.noRealizada),
        fila('terminada', estado: EstadoGuia.enCurso),
      ],
      desde: desde,
      ahora: ahora,
    );
    await db.eventosDao.insertar(
      filaEvento('i', guiaId: 'iniciada', tipo: TipoEvento.inicio),
      [],
    );
    await db.eventosDao.insertar(
      filaEvento('f', guiaId: 'terminada', tipo: TipoEvento.fin),
      [],
    );

    expect(await ids(), ['iniciada', 'pendiente']);
    expect(
      [
        for (final f in await dao.observarGuias(historicas: true).first)
          f.guia.id,
      ],
      // De la más nueva a la más vieja.
      ['terminada', 'no-realizada', 'finalizada'],
    );
    expect(await dao.observarCantidadPorEmpresa().first, {'e1': 2});
    expect(await dao.observarCantidadPorEmpresa(historicas: true).first, {
      'e1': 3,
    });
  });

  test('no precarga la ruta ni el vehículo de las del historial', () async {
    await dao.reconciliar(
      [
        fila('vigente', vehiculoId: 'v1'),
        fila('historica', estado: EstadoGuia.finalizada, vehiculoId: 'v2'),
      ],
      desde: desde,
      ahora: ahora,
    );

    expect(await db.rutasGuiaDao.idsFaltantes(), ['vigente']);
    expect(await db.vehiculosDao.idsFaltantes(), ['v1']);
  });
}
