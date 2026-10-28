import 'package:carga_uy/data/repositories/repositorio_vehiculos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/coordenada.dart';
import 'package:carga_uy/domain/models/enums_guia.dart';
import 'package:carga_uy/domain/models/error_sincronizacion.dart';
import 'package:carga_uy/domain/models/guia.dart';
import 'package:carga_uy/ui/guias/view_models/guias_view_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  // El ViewModel escucha el ciclo de vida de la app.
  TestWidgetsFlutterBinding.ensureInitialized();

  late (int, Object?) Function(RequestFalso) responder;
  final vigentes = guiasViewModelProvider(historicas: false);
  final historial = guiasViewModelProvider(historicas: true);

  ProviderContainer crear() {
    final baseDeDatos = createTestDatabase();
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(baseDeDatos),
        apiClientProvider.overrideWithValue(
          ApiClient(
            dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
              ..httpClientAdapter = AdaptadorHttpFalso((r) => responder(r)),
          ),
        ),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await baseDeDatos.close();
    });
    // Mantiene vivos los providers autoDispose.
    container.listen(vigentes, (_, _) {});
    container.listen(historial, (_, _) {});
    return container;
  }

  (int, Object?) servidor(RequestFalso r) => switch (r.ruta) {
    '/vehiculos/v1' => (200, vehiculoJson()),
    '/guias/mias' when r.query['vigentes'] == 'true' => (
      200,
      paginaJson([
        guiaJson(id: 'a', empresaId: 'e1'),
        guiaJson(id: 'b', empresaId: 'e2'),
      ]),
    ),
    '/guias/mias' => (
      200,
      paginaJson([
        guiaJson(id: 'h1', estado: 'FINALIZADA', fecha: '2026-10-10'),
        guiaJson(id: 'h2', estado: 'NO_REALIZADA', fecha: '2026-10-12'),
      ]),
    ),
    _ => (
      200,
      [
        empresaJson(id: 'e1', nombre: 'Alfa'),
        empresaJson(id: 'e2', nombre: 'Beta'),
      ],
    ),
  };

  test('al abrirse refresca y muestra las guías con su empresa', () async {
    responder = servidor;
    final container = crear();
    expect(container.read(vigentes).guias, isNull);

    await pumpEventQueue();

    final state = container.read(vigentes);
    expect(state.refrescando, isFalse);
    expect(state.error, isNull);
    expect(state.ultimaSincronizacion, isNotNull);
    expect(state.empresas.map((e) => e.nombre), ['Alfa', 'Beta']);
    expect(
      {for (final g in state.guias!) g.id: g.empresaNombre},
      {'a': 'Alfa', 'b': 'Beta'},
    );
  });

  test('filtra por empresa', () async {
    responder = servidor;
    final container = crear();
    await pumpEventQueue();

    container.read(vigentes.notifier).seleccionarEmpresa('e2');
    await pumpEventQueue();

    final state = container.read(vigentes);
    expect(state.empresaSeleccionada, 'e2');
    expect(state.guias!.map((g) => g.id), ['b']);
    // Las cantidades no dependen del filtro.
    expect(state.cantidadPorEmpresa, {'e1': 1, 'e2': 1});
    expect(state.cantidadTotal, 2);
  });

  test('el historial muestra las finalizadas y no realizadas', () async {
    responder = servidor;
    final container = crear();
    await pumpEventQueue();

    final state = container.read(historial);
    expect(state.historicas, isTrue);
    // De la más nueva a la más vieja.
    expect(state.guias!.map((g) => g.id), ['h2', 'h1']);
    expect(state.cantidadPorEmpresa, {'e1': 2});
    expect(container.read(vigentes).guias!.map((g) => g.id), ['a', 'b']);
  });

  test('al refrescar precarga los vehículos de las guías', () async {
    responder = servidor;
    final container = crear();
    await pumpEventQueue();

    final vehiculo = await container
        .read(repositorioVehiculosProvider)
        .observarVehiculo('v1')
        .first;
    expect(vehiculo?.matricula, 'SBC 4821');
  });

  test('si falla el refresco conserva las guías guardadas', () async {
    responder = servidor;
    final container = crear();
    await pumpEventQueue();

    responder = (_) => throw DioException.connectionError(
      requestOptions: RequestOptions(),
      reason: 'sin red',
    );
    await container.read(vigentes.notifier).refrescar();

    final state = container.read(vigentes);
    expect(state.error?.tipo, TipoErrorSincronizacion.sinConexion);
    expect(state.guias, hasLength(2));
  });

  test('secciones agrupa por estado, primero las en curso', () {
    Guia guia(String id, EstadoGuia estado) => Guia(
      id: id,
      empresaId: 'e1',
      rubroCliente: Rubro.otro,
      tipoCarga: TipoCarga.general,
      pesoCarga: 1,
      fecha: DateTime(2026, 10, 20),
      origen: 'A',
      destino: 'B',
      ubicacionOrigen: const Coordenada(latitud: 0, longitud: 0),
      ubicacionDestino: const Coordenada(latitud: 0, longitud: 0),
      estado: estado,
      creado: DateTime(2026),
    );

    final state = GuiasState(
      guias: [
        guia('p1', EstadoGuia.pendiente),
        guia('c1', EstadoGuia.enCurso),
        guia('p2', EstadoGuia.pendiente),
      ],
    );

    // Listas y no records: un record compara sus campos con ==, y dos List
    // con los mismos elementos no son iguales.
    expect(
      [
        for (final s in state.secciones)
          [s.estado, for (final g in s.guias) g.id],
      ],
      [
        [EstadoGuia.enCurso, 'c1'],
        [EstadoGuia.pendiente, 'p1', 'p2'],
      ],
    );
    expect(const GuiasState().secciones, isEmpty);

    final historicas = GuiasState(
      historicas: true,
      guias: [
        guia('n1', EstadoGuia.noRealizada),
        guia('f1', EstadoGuia.finalizada),
      ],
    );
    expect(
      [
        for (final s in historicas.secciones)
          [s.estado, for (final g in s.guias) g.id],
      ],
      [
        [EstadoGuia.finalizada, 'f1'],
        [EstadoGuia.noRealizada, 'n1'],
      ],
    );
  });
}
