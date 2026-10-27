import 'dart:async';

import 'package:carga_uy/data/repositories/repositorio_eventos.dart';
import 'package:carga_uy/data/repositories/repositorio_guias.dart';
import 'package:carga_uy/data/repositories/repositorio_rutas.dart';
import 'package:carga_uy/data/repositories/repositorio_vehiculos.dart';
import 'package:carga_uy/data/services/local/almacen_fotos_eventos.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/domain/models/error_sincronizacion.dart';
import 'package:carga_uy/domain/models/enums_evento.dart';
import 'package:carga_uy/domain/models/ruta_guia.dart';
import 'package:carga_uy/ui/guias/view_models/detalle_guia_view_model.dart';
import 'package:carga_uy/utils/reloj.dart';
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
    final cliente = api();
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(baseDeDatos),
        apiClientProvider.overrideWithValue(cliente),
        relojProvider.overrideWithValue(() => DateTime(2026, 10, 20, 9)),
        // Con sesión y sin enviar.
        repositorioEventosProvider.overrideWithValue(
          RepositorioEventos(
            dao: baseDeDatos.eventosDao,
            api: cliente,
            fotos: AlmacenFotosEventos(
              directorioBase: () => throw UnimplementedError(),
            ),
            ubicacion: () async => null,
            ciActual: () => '12345678',
            alRegistrar: () {},
          ),
        ),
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

  test('al abrir trae la ruta y la muestra', () async {
    await guardarGuia();
    responder = (r) =>
        r.ruta == '/guias/g1/ruta' ? (200, rutaJson()) : sinRed(r);

    abrir();
    await pumpEventQueue();

    expect(
      container.read(provider).ruta,
      isA<RutaDisponible>().having(
        (r) => r.ruta.distanciaKm,
        'distanciaKm',
        496.812,
      ),
    );
  });

  test('con la ruta en caché la muestra aunque no haya conexión', () async {
    await guardarGuia();
    responder = (_) => (200, rutaJson());
    await container.read(repositorioRutasProvider).refrescar('g1');
    responder = sinRed;

    abrir();
    await pumpEventQueue();

    expect(container.read(provider).ruta, isA<RutaDisponible>());
  });

  test('una guía que no está se lee como null', () async {
    abrir();
    await pumpEventQueue();

    final state = container.read(provider);
    expect(state.guiaLeida, isTrue);
    expect(state.guia, isNull);
  });

  group('impedimentoInicio', () {
    /// Guarda g1 (pendiente, con [fecha]) junto con [otras]. Hoy es el
    /// 20/10/2026.
    Future<void> guardar({
      String fecha = '2026-10-20',
      List<Map<String, dynamic>> otras = const [],
    }) async {
      responder = (r) => r.ruta.contains('/guias/mias')
          ? (200, paginaJson([guiaJson(id: 'g1', fecha: fecha), ...otras]))
          : sinRed(r);
      await container.read(repositorioGuiasProvider).refrescar();
      abrir();
      await pumpEventQueue();
    }

    ImpedimentoInicio? impedimento() =>
        container.read(provider.notifier).impedimentoInicio;

    test('se puede iniciar el día de salida o después', () async {
      await guardar();
      expect(impedimento(), isNull);
    });

    test('con la fecha pasada se puede iniciar', () async {
      await guardar(fecha: '2026-10-15');
      expect(impedimento(), isNull);
    });

    test('con la fecha futura no se puede iniciar', () async {
      await guardar(fecha: '2026-10-21');
      expect(impedimento(), ImpedimentoInicio.fechaFutura);
    });

    test('con otra guía en curso no se puede iniciar', () async {
      await guardar(
        otras: [guiaJson(id: 'g2', estado: 'EN_CURSO')],
      );
      expect(impedimento(), ImpedimentoInicio.otraGuiaEnCurso);
    });

    test('iniciar con un impedimento no registra nada', () async {
      await guardar(
        otras: [guiaJson(id: 'g2', estado: 'EN_CURSO')],
      );

      expect(await container.read(provider.notifier).iniciarViaje(), isFalse);
      await pumpEventQueue();

      expect(container.read(provider).eventos, isEmpty);
    });

    test('después de iniciar, la propia guía no se impide', () async {
      await guardar();

      expect(await container.read(provider.notifier).iniciarViaje(), isTrue);
      await pumpEventQueue();

      expect(container.read(provider).guiaEnCursoId, 'g1');
      expect(impedimento(), isNull);
      expect(container.read(provider).eventos.single.tipo, TipoEvento.inicio);
    });
  });
}
