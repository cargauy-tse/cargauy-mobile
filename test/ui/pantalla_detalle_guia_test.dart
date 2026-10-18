import 'package:carga_uy/data/repositories/repositorio_guias.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/ui/core/themes/app_theme.dart';
import 'package:carga_uy/ui/guias/widgets/pantalla_detalle_guia.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  late (int, Object?) Function(RequestFalso) responder;

  (int, Object?) sinRed(RequestFalso _) => throw DioException.connectionError(
    requestOptions: RequestOptions(),
    reason: 'sin red',
  );

  /// Guarda la guía y abre su detalle; el vehículo responde con [vehiculo].
  Future<void> abrir(
    WidgetTester tester, {
    String estado = 'EN_CURSO',
    (int, Object?) Function(RequestFalso)? vehiculo,
  }) async {
    final baseDeDatos = createTestDatabase();
    addTearDown(baseDeDatos.close);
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
    addTearDown(container.dispose);

    responder = (_) => (
      200,
      paginaJson([
        guiaJson(
          id: 'abcd1234-0000',
          estado: estado,
          origen: 'Puerto de Montevideo',
          destino: 'Planta Paysandú',
        ),
      ]),
    );
    await tester.runAsync(
      () => container.read(repositorioGuiasProvider).refrescar(),
    );
    responder = vehiculo ?? sinRed;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light,
          home: const PantallaDetalleGuia(guiaId: 'abcd1234-0000'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('muestra la guía y su vehículo', (tester) async {
    await abrir(tester, vehiculo: (_) => (200, vehiculoJson()));

    expect(find.text('ABCD1234'), findsOneWidget);
    expect(find.text('En viaje'), findsOneWidget);
    expect(find.text('Puerto de Montevideo'), findsOneWidget);
    expect(find.text('Planta Paysandú'), findsOneWidget);
    expect(find.text('Carga general'), findsOneWidget);
    expect(find.text('15.000,5 kg'), findsOneWidget);
    expect(find.text('Ver ruta en Mapas'), findsOneWidget);
    expect(find.text('Volvo FH'), findsOneWidget);
    expect(find.text('Matrícula SBC 4821'), findsOneWidget);
  });

  testWidgets('sin el vehículo en caché y sin conexión no está disponible', (
    tester,
  ) async {
    await abrir(tester);

    expect(find.text('Información no disponible'), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);
  });

  testWidgets('solo las guías en curso permiten registrar eventos', (
    tester,
  ) async {
    await abrir(tester, estado: 'PENDIENTE');

    expect(find.text('Registrar evento'), findsNothing);
    expect(find.text('Finalizar viaje'), findsNothing);
  });

  testWidgets('la hoja de eventos cambia los campos según el tipo', (
    tester,
  ) async {
    await abrir(tester);

    await tester.tap(find.text('Registrar evento'));
    await tester.pumpAndSettle();
    expect(find.text('Guía ABCD1234'), findsOneWidget);
    expect(find.text('Kilogramos cargados'), findsOneWidget);
    expect(find.text('Peso total cargado en este punto.'), findsOneWidget);
    expect(find.byIcon(Icons.close), findsNothing);

    await tester.tap(find.text('Carga'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Descarga').last);
    await tester.pumpAndSettle();
    expect(find.text('Kilogramos descargados'), findsOneWidget);

    await tester.tap(find.text('Descarga'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Incidente').last);
    await tester.pumpAndSettle();
    expect(find.text('Descripción del incidente'), findsOneWidget);
    expect(find.text('Kilogramos descargados'), findsNothing);
  });
}
