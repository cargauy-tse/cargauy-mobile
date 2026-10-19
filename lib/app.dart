import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'data/services/sincronizacion/sincronizador_eventos.dart';
import 'routing/router.dart';
import 'ui/core/themes/app_theme.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Envía los eventos pendientes mientras la app está abierta.
    ref.watch(sincronizadorEventosProvider);
    return MaterialApp.router(
      title: 'CargaUY',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
