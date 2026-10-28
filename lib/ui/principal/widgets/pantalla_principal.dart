import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Contenedor de las rutas autenticadas: muestra la pestaña activa y la barra
/// de navegación inferior.
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key, required this.navegacion});

  final StatefulNavigationShell navegacion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navegacion,
      bottomNavigationBar: DecoratedBox(
        // Sombra hacia arriba para separar la barra del contenido; la elevación
        // de Material proyecta la sombra hacia abajo y aquí no se vería.
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow
                  .withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: navegacion.currentIndex,
          // Volver a tocar la pestaña activa la regresa a su ruta inicial.
          onDestinationSelected: (indice) => navegacion.goBranch(
            indice,
            initialLocation: indice == navegacion.currentIndex,
          ),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.local_shipping_outlined),
              selectedIcon: Icon(Icons.local_shipping),
              label: 'Guías',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history),
              label: 'Historial',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Ajustes',
            ),
          ],
        ),
      ),
    );
  }
}
