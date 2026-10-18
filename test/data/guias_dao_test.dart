import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/local/daos/guias_dao.dart';
import 'package:carga_uy/domain/models/enums_guia.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

import '../testing/test_database.dart';

void main() {
  late AppDatabase db;
  late GuiasDao dao;
  final ahora = DateTime.utc(2026, 10, 17, 12);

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
    vehiculoId: const Value(null),
    choferId: const Value(null),
    creado: ahora,
  );

  Future<List<String>> ids({String? empresaId}) async => [
    for (final f in await dao.observarGuias(empresaId: empresaId).first)
      f.guia.id,
  ];

  group('reconciliar', () {
    test('inserta, actualiza y borra las que faltan', () async {
      await dao.reconciliar([fila('a'), fila('b')], ahora: ahora);
      await dao.reconciliar([
        fila('b', origen: 'Paysandú'),
        fila('c'),
      ], ahora: ahora);

      final filas = await dao.observarGuias().first;
      expect(filas.map((f) => f.guia.id), unorderedEquals(['b', 'c']));
      expect(filas.firstWhere((f) => f.guia.id == 'b').guia.origen, 'Paysandú');
    });

    test('una lista vacía borra todas', () async {
      await dao.reconciliar([fila('a')], ahora: ahora);
      await dao.reconciliar([], ahora: ahora);

      expect(await ids(), isEmpty);
    });

    test('no borra las de conservar', () async {
      await dao.reconciliar([fila('a'), fila('b')], ahora: ahora);
      await dao.reconciliar([fila('b')], conservar: {'a'}, ahora: ahora);

      expect(await ids(), unorderedEquals(['a', 'b']));
    });

    test('registra la última sincronización', () async {
      expect(await dao.observarUltimaSincronizacion().first, isNull);

      await dao.reconciliar([], ahora: ahora);

      expect((await dao.observarUltimaSincronizacion().first)?.toUtc(), ahora);
    });
  });

  test('ordena primero las en curso y después por fecha', () async {
    await dao.reconciliar([
      fila('tarde', fecha: '2026-10-25'),
      fila('pronto', fecha: '2026-10-18'),
      fila('en-curso', fecha: '2026-10-30', estado: EstadoGuia.enCurso),
    ], ahora: ahora);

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
    await dao.reconciliar([
      fila('a', empresaId: 'e1'),
      fila('b', empresaId: 'e2'),
    ], ahora: ahora);

    final todas = await dao.observarGuias().first;
    expect(
      {for (final f in todas) f.guia.id: f.empresaNombre},
      {'a': 'Transportes SA', 'b': null},
    );
    expect(await ids(empresaId: 'e2'), ['b']);
  });

  test('cuenta las guías de cada empresa', () async {
    await dao.reconciliar([
      fila('a', empresaId: 'e1'),
      fila('b', empresaId: 'e1'),
      fila('c', empresaId: 'e2'),
    ], ahora: ahora);

    expect(await dao.observarCantidadPorEmpresa().first, {'e1': 2, 'e2': 1});
  });
}
