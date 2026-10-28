import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/repositories/repositorio_auth.dart';
import '../ui/ajustes/widgets/pantalla_ajustes.dart';
import '../ui/guias/widgets/pantalla_detalle_guia.dart';
import '../ui/guias/widgets/pantalla_guias.dart';
import '../ui/login/widgets/login_screen.dart';
import '../ui/principal/widgets/pantalla_principal.dart';
import 'routes.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final navegadorRaiz = GlobalKey<NavigatorState>();
  final auth = ref.watch(repositorioAuthProvider);
  final refresco = _RefrescoRouter(auth.cambiosAutenticacion);

  final router = GoRouter(
    navigatorKey: navegadorRaiz,
    initialLocation: Routes.guias,
    refreshListenable: refresco,
    // Sin sesión solo se puede estar en el login; con sesión, nunca en él.
    redirect: (_, state) {
      final enLogin = state.matchedLocation == Routes.login;
      if (!auth.estaAutenticado) return enLogin ? null : Routes.login;
      return enLogin ? Routes.guias : null;
    },
    routes: [
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),
      // Rutas autenticadas: una rama por pestaña, cada una con su propio stack.
      StatefulShellRoute.indexedStack(
        builder: (_, _, navegacion) =>
            PantallaPrincipal(navegacion: navegacion),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.guias,
                builder: (_, _) => const PantallaGuias(),
                routes: [
                  GoRoute(
                    path: ':id',
                    // Pantalla completa, sin la barra de navegación.
                    parentNavigatorKey: navegadorRaiz,
                    builder: (_, state) => PantallaDetalleGuia(
                      guiaId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.historial,
                builder: (_, _) => const PantallaGuias(historicas: true),
                routes: [
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: navegadorRaiz,
                    builder: (_, state) => PantallaDetalleGuia(
                      guiaId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.ajustes,
                builder: (_, _) => const PantallaAjustes(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresco.dispose();
  });
  return router;
}

/// Re-evalúa las redirecciones cada vez que cambia el estado de la sesión.
class _RefrescoRouter extends ChangeNotifier {
  _RefrescoRouter(Stream<bool> cambios) {
    _suscripcion = cambios.listen((_) => notifyListeners());
  }

  late final StreamSubscription<bool> _suscripcion;

  @override
  void dispose() {
    _suscripcion.cancel();
    super.dispose();
  }
}
