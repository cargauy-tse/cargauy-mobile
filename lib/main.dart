import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/repositories/repositorio_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // La sesión se carga antes del primer frame (mientras se ve el splash
  // nativo) para que el router sepa de entrada si hay usuario autenticado.
  final container = ProviderContainer();
  await container.read(repositorioAuthProvider).inicializar();

  runApp(UncontrolledProviderScope(container: container, child: const App()));
}
