import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/themes/dimens.dart';
import '../view_models/ajustes_view_model.dart';

class PantallaAjustes extends ConsumerWidget {
  const PantallaAjustes({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(ajustesViewModelProvider);
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes'), scrolledUnderElevation: 0),
      // El botón queda al pie de la pantalla; si el contenido no entra, se
      // desplaza junto con él.
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state != null) ...[
                  _EncabezadoPerfil(state),
                  Padding(
                    padding: const EdgeInsets.all(Dimens.paddingM),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _TituloSeccion('Datos personales'),
                        Card(
                          margin: EdgeInsets.zero,
                          child: Column(
                            children: [
                              _Dato(
                                icono: Icons.badge_outlined,
                                etiqueta: 'Cédula de identidad',
                                valor: state.ci,
                              ),
                              const Divider(height: 1),
                              _Dato(
                                icono: Icons.local_shipping_outlined,
                                etiqueta: 'Rol',
                                valor: state.rol,
                              ),
                              const Divider(height: 1),
                              const _Dato(
                                icono: Icons.verified_user_outlined,
                                etiqueta: 'Autenticado con',
                                valor: 'ID Uruguay',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(Dimens.paddingM),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: tema.colorScheme.error,
                      side: BorderSide(color: tema.colorScheme.error),
                      padding: const EdgeInsets.symmetric(
                        vertical: Dimens.paddingM,
                      ),
                    ),
                    icon: const Icon(Icons.logout),
                    label: const Text('Cerrar sesión'),
                    onPressed: () async {
                      if (await _confirmarCierre(context)) {
                        await ref
                            .read(ajustesViewModelProvider.notifier)
                            .cerrarSesion();
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _confirmarCierre(BuildContext context) async {
    final tema = Theme.of(context);
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        // Blanco (surface) en vez del surfaceContainerHigh de Material 3.
        backgroundColor: tema.colorScheme.surface,
        icon: Icon(Icons.logout, color: tema.colorScheme.error),
        title: const Text('¿Cerrar sesión?'),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: tema.colorScheme.error,
              foregroundColor: tema.colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
    return confirmado ?? false;
  }
}

/// Continúa el color del app bar con el avatar, nombre y rol del usuario.
class _EncabezadoPerfil extends StatelessWidget {
  const _EncabezadoPerfil(this.state);

  final AjustesState state;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final fondo = tema.appBarTheme.backgroundColor ?? tema.colorScheme.surface;
    final frente =
        tema.appBarTheme.foregroundColor ?? tema.colorScheme.onSurface;

    return ColoredBox(
      color: fondo,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Dimens.paddingM,
          Dimens.paddingS,
          Dimens.paddingM,
          Dimens.paddingL,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: frente,
              foregroundColor: fondo,
              child: Text(
                state.iniciales,
                style: tema.textTheme.titleLarge?.copyWith(
                  color: fondo,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: Dimens.paddingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.nombreCompleto,
                    style: tema.textTheme.titleLarge?.copyWith(
                      color: frente,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: Dimens.paddingXs),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: frente.withValues(alpha: 0.15),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(Dimens.radius),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Dimens.paddingS,
                        vertical: Dimens.paddingXs / 2,
                      ),
                      child: Text(
                        state.rol,
                        style: tema.textTheme.labelMedium?.copyWith(
                          color: frente,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TituloSeccion extends StatelessWidget {
  const _TituloSeccion(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(
        left: Dimens.paddingXs,
        bottom: Dimens.paddingS,
      ),
      child: Text(
        texto.toUpperCase(),
        style: tema.textTheme.labelMedium?.copyWith(
          color: tema.colorScheme.onSurfaceVariant,
          letterSpacing: 0.8,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato({
    required this.icono,
    required this.etiqueta,
    required this.valor,
  });

  final IconData icono;
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return ListTile(
      leading: Icon(icono, color: tema.colorScheme.primary),
      title: Text(
        etiqueta,
        style: tema.textTheme.bodySmall?.copyWith(
          color: tema.colorScheme.onSurfaceVariant,
        ),
      ),
      subtitle: Text(
        valor,
        style: tema.textTheme.bodyLarge?.copyWith(
          color: tema.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
