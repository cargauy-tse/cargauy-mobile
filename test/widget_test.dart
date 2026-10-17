import 'package:carga_uy/app.dart';
import 'package:carga_uy/data/repositories/repositorio_auth.dart';
import 'package:carga_uy/data/services/secure/almacenamiento_seguro.dart';
import 'package:carga_uy/data/services/secure/models/sesion_guardada.dart';
import 'package:carga_uy/data/services/remote/api_client.dart';
import 'package:carga_uy/ui/ajustes/widgets/pantalla_ajustes.dart';
import 'package:carga_uy/ui/guias/widgets/pantalla_guias.dart';
import 'package:carga_uy/ui/login/widgets/login_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'testing/fakes.dart';

void main() {
  Future<ProviderContainer> iniciarApp(
    WidgetTester tester, {
    SesionGuardada? guardada,
  }) async {
    final container = ProviderContainer(
      overrides: [
        almacenamientoSeguroProvider.overrideWithValue(
          AlmacenamientoSeguroFalso(guardada),
        ),
        apiClientProvider.overrideWith(
          (ref) => ApiClient(
            dio: Dio(BaseOptions(baseUrl: 'https://api.test/api'))
              ..httpClientAdapter = AdaptadorHttpFalso(
                (_) => (200, sesionJson()),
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
}
