import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/ui/core/themes/app_theme.dart';
import 'package:carga_uy/ui/guias/widgets/pantalla_guias.dart';
import 'package:carga_uy/ui/guias/widgets/tarjeta_guia.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../testing/fakes.dart';
import '../testing/test_database.dart';

void main() {
  /// Abre la lista (o el historial) con esas guías en el servidor.
  Future<void> abrir(
    WidgetTester tester, {
    bool historicas = false,
    List<Map<String, dynamic>> vigentes = const [],
    List<Map<String, dynamic>> historial = const [],
  }) async {
    final baseDeDatos = createTestDatabase();
    addTearDown(baseDeDatos.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(baseDeDatos),
          apiClientProvider.overrideWithValue(
            ApiClient(
              dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
                ..httpClientAdapter = AdaptadorHttpFalso(
                  (r) => switch (r.ruta) {
                    '/guias/mias' => (
                      200,
                      paginaJson(
                        r.query['vigentes'] == 'true' ? vigentes : historial,
                      ),
                    ),
                    _ => (
                      200,
                      [
                        empresaJson(id: 'e1', nombre: 'Alfa'),
                        empresaJson(id: 'e2', nombre: 'Beta'),
                      ],
                    ),
                  },
                ),
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: PantallaGuias(historicas: historicas),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('el selector filtra las guías por empresa', (tester) async {
    await abrir(
      tester,
      vigentes: [
        guiaJson(id: 'a', empresaId: 'e1', origen: 'Rivera'),
        guiaJson(id: 'b', empresaId: 'e2', origen: 'Colonia'),
      ],
    );
    expect(find.byType(TarjetaGuia), findsNWidgets(2));

    await tester.tap(find.text('Todas las empresas'));
    await tester.pumpAndSettle();
    expect(find.text('Filtrar por empresa'), findsOneWidget);
    expect(find.text('2 guías'), findsOneWidget);
    expect(find.text('1 guía'), findsNWidgets(2));

    // Cerrar sin elegir (tocando fuera de la hoja) no cambia el filtro.
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('Filtrar por empresa'), findsNothing);
    expect(find.byType(TarjetaGuia), findsNWidgets(2));

    await tester.tap(find.text('Todas las empresas'));
    await tester.pumpAndSettle();
    // La hoja se apila encima: su opción es la última coincidencia.
    await tester.tap(find.text('Beta').last);
    await tester.pumpAndSettle();

    expect(find.text('Filtrar por empresa'), findsNothing);
    expect(find.byType(TarjetaGuia), findsOneWidget);
    expect(find.text('Colonia'), findsOneWidget);
    expect(find.text('Rivera'), findsNothing);
  });

  testWidgets('el historial muestra solo las finalizadas y no realizadas', (
    tester,
  ) async {
    await abrir(
      tester,
      historicas: true,
      vigentes: [guiaJson(id: 'a', origen: 'Rivera')],
      historial: [
        guiaJson(id: 'f', estado: 'FINALIZADA', origen: 'Colonia'),
        guiaJson(id: 'n', estado: 'NO_REALIZADA', origen: 'Salto'),
      ],
    );

    expect(find.text('Historial'), findsOneWidget);
    expect(find.text('FINALIZADAS'), findsOneWidget);
    expect(find.text('NO REALIZADAS'), findsOneWidget);
    expect(find.byType(TarjetaGuia), findsNWidgets(2));
    expect(find.text('Rivera'), findsNothing);
  });

  testWidgets('el historial vacío lo dice', (tester) async {
    await abrir(tester, historicas: true, vigentes: [guiaJson()]);

    expect(
      find.text('No tiene guías finalizadas en los últimos 30 días'),
      findsOneWidget,
    );
  });
}
