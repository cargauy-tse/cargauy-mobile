import 'dart:async';

import 'package:carga_uy/data/repositories/repositorio_guias.dart';
import 'package:carga_uy/data/repositories/repositorio_vehiculos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/error_sincronizacion.dart';
import 'package:carga_uy/ui/guias/view_models/detalle_guia_view_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late AppDatabase baseDeDatos;
  late ProviderContainer container;
  late (int, Object?) Function(RequestFalso) responder;
  Completer<void>? respuesta;

  final provider = detalleGuiaViewModelProvider('g1');

  ApiClient api() => ApiClient(
    dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
      ..httpClientAdapter = AdaptadorHttpFalso(
        (r) => responder(r),
        esperar: () => respuesta?.future ?? Future.value(),
      ),
  );

  (int, Object?) sinRed(RequestFalso _) => throw DioException.connectionError(
    requestOptions: RequestOptions(),
    reason: 'sin red',
  );

  setUp(() {
    respuesta = null;
    baseDeDatos = createTestDatabase();
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(baseDeDatos),
        apiClientProvider.overrideWithValue(api()),
      ],
    );
  });
  tearDown(() async {
    container.dispose();
    await baseDeDatos.close();
  });

  Future<void> guardarGuia({String? vehiculoId = 'v1'}) async {
    responder = (_) => (
      200,
      paginaJson([
        guiaJson(id: 'g1', estado: 'EN_CURSO', vehiculoId: vehiculoId),
      ]),
    );
    await container.read(repositorioGuiasProvider).refrescar();
  }

  DetalleGuiaState abrir() {
    container.listen(provider, (_, _) {});
    return container.read(provider);
  }

  test('sin vehículo en caché carga y después lo muestra', () async {
    await guardarGuia();
    responder = (_) => (200, vehiculoJson());
    respuesta = Completer();

    expect(abrir().guiaLeida, isFalse);
    await pumpEventQueue();
    var state = container.read(provider);
    expect(state.guia?.id, 'g1');
    expect(state.estadoVehiculo, EstadoVehiculo.cargando);

    respuesta!.complete();
    await pumpEventQueue();
    state = container.read(provider);
    expect(state.estadoVehiculo, EstadoVehiculo.disponible);
    expect(state.vehiculo?.matricula, 'SBC 4821');
  });

  test('sin vehículo en caché y sin conexión no está disponible', () async {
    await guardarGuia();
    responder = sinRed;
    respuesta = Completer();

    abrir();
    await pumpEventQueue();
    // Mientras el request no falla, sigue cargando.
    expect(container.read(provider).estadoVehiculo, EstadoVehiculo.cargando);

    respuesta!.complete();
    await pumpEventQueue();
    final state = container.read(provider);
    expect(state.estadoVehiculo, EstadoVehiculo.noDisponible);
    expect(state.errorVehiculo?.tipo, TipoErrorSincronizacion.sinConexion);
  });

  test('reintentar trae el vehículo al volver la conexión', () async {
    await guardarGuia();
    responder = sinRed;
    abrir();
    await pumpEventQueue();
    expect(
      container.read(provider).estadoVehiculo,
      EstadoVehiculo.noDisponible,
    );

    responder = (_) => (200, vehiculoJson());
    await container.read(provider.notifier).refrescarVehiculo();
    await pumpEventQueue();

    expect(container.read(provider).estadoVehiculo, EstadoVehiculo.disponible);
  });

  test('con el vehículo en caché lo muestra aunque no haya conexión', () async {
    await guardarGuia();
    responder = (_) => (200, vehiculoJson());
    await container.read(repositorioVehiculosProvider).refrescar('v1');
    responder = sinRed;

    abrir();
    await pumpEventQueue();

    final state = container.read(provider);
    expect(state.estadoVehiculo, EstadoVehiculo.disponible);
    expect(state.vehiculo?.matricula, 'SBC 4821');
  });

  test('una guía sin vehículo no lo pide', () async {
    await guardarGuia(vehiculoId: null);
    responder = (_) => fail('no debería pedir nada');

    abrir();
    await pumpEventQueue();

    expect(container.read(provider).estadoVehiculo, EstadoVehiculo.sinAsignar);
  });

  test('una guía que no está se lee como null', () async {
    abrir();
    await pumpEventQueue();

    final state = container.read(provider);
    expect(state.guiaLeida, isTrue);
    expect(state.guia, isNull);
  });
}
