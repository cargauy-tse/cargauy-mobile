import 'package:carga_uy/app.dart';
import 'package:carga_uy/data/repositories/repositorio_auth.dart';
import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/data/services/secure/almacenamiento_seguro.dart';
import 'package:carga_uy/data/services/secure/models/sesion_guardada.dart';
import 'package:carga_uy/ui/ajustes/widgets/pantalla_ajustes.dart';
import 'package:carga_uy/ui/guias/widgets/pantalla_detalle_guia.dart';
import 'package:carga_uy/ui/guias/widgets/pantalla_guias.dart';
import 'package:carga_uy/ui/guias/widgets/tarjeta_guia.dart';
import 'package:carga_uy/ui/login/widgets/login_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'testing/fakes.dart';
import 'testing/test_database.dart';

void main() {
  Future<ProviderContainer> iniciarApp(
    WidgetTester tester, {
    SesionGuardada? guardada,
  }) async {
    final baseDeDatos = createTestDatabase();
    addTearDown(baseDeDatos.close);
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(baseDeDatos),
        almacenamientoSeguroProvider.overrideWithValue(
          AlmacenamientoSeguroFalso(guardada),
        ),
        apiClientProvider.overrideWith(
          (ref) => ApiClient(
            dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
              ..httpClientAdapter = AdaptadorHttpFalso(
                (r) => switch (r.ruta) {
                  '/guias/mias' => (200, paginaJson([guiaJson()])),
                  '/empresas/mias' => (200, [empresaJson()]),
                  '/vehiculos/v1' => (200, vehiculoJson()),
                  _ => (200, sesionJson()),
                },
              ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await container.read(repositorioAuthProvider).inicializar();
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const App()),
    );
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('sin sesión arranca en el login', (tester) async {
    await iniciarApp(tester);

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Ingresar con ID Uruguay'), findsOneWidget);
  });

  testWidgets(
    'con sesión arranca en guías y el logout de ajustes vuelve al login',
    (tester) async {
      await iniciarApp(tester, guardada: sesionGuardada());

      expect(find.byType(PantallaGuias), findsOneWidget);
      final enTarjeta = find.byType(TarjetaGuia);
      expect(enTarjeta, findsOneWidget);
      for (final texto in ['Montevideo', 'Salto', 'Transportes SA']) {
        expect(
          find.descendant(of: enTarjeta, matching: find.text(texto)),
          findsOneWidget,
        );
      }
      expect(find.text('PENDIENTES'), findsOneWidget);
      expect(find.text('Todas las empresas'), findsOneWidget);

      await tester.tap(find.text('Ajustes'));
      await tester.pumpAndSettle();
      expect(find.byType(PantallaAjustes), findsOneWidget);
      expect(find.text('Ana Pérez'), findsOneWidget);
      expect(find.text('AP'), findsOneWidget);
      expect(find.text('1.234.567-8'), findsOneWidget);

      // Cancelar el diálogo mantiene la sesión.
      await tester.tap(find.text('Cerrar sesión'));
      await tester.pumpAndSettle();
      expect(find.text('¿Cerrar sesión?'), findsOneWidget);
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(find.byType(PantallaAjustes), findsOneWidget);

      await tester.tap(find.text('Cerrar sesión'));
      await tester.pumpAndSettle();
      // El diálogo se apila encima: su acción es la última coincidencia.
      await tester.tap(find.text('Cerrar sesión').last);
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
    },
  );

  testWidgets('en iOS el detalle entra con transición y se cierra deslizando', (
    tester,
  ) async {
    // go_router solo anima las páginas si reconoce el MaterialApp: con el de
    // otro paquete usa NoTransitionPage y no hay transición ni gesto.
    await iniciarApp(tester, guardada: sesionGuardada());

    await tester.tap(find.byType(TarjetaGuia));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    final ruta = ModalRoute.of(
      tester.element(find.byType(PantallaDetalleGuia)),
    )!;
    expect(ruta.animation!.isCompleted, isFalse);
    await tester.pumpAndSettle();

    // Desde el borde izquierdo hacia la derecha.
    await tester.dragFrom(const Offset(5, 300), const Offset(500, 0));
    await tester.pumpAndSettle();

    expect(find.byType(PantallaDetalleGuia), findsNothing);
    expect(find.byType(PantallaGuias), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
