import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/themes/dimens.dart';
import '../view_models/login_view_model.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginViewModelProvider);
    final tema = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Dimens.paddingL),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _Logo(),
                const SizedBox(height: Dimens.paddingS),
                Text(
                  'Ingrese con su cuenta de ID Uruguay para comenzar.',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.bodyMedium,
                ),
                const SizedBox(height: Dimens.paddingL + Dimens.paddingS),
                FilledButton(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimens.paddingL,
                      vertical: Dimens.paddingM,
                    ),
                    textStyle: tema.textTheme.titleSmall,
                  ),
                  onPressed: state.cargando
                      ? null
                      : ref.read(loginViewModelProvider.notifier).iniciarSesion,
                  child: state.cargando
                      ? const SizedBox.square(
                          dimension: Dimens.paddingM,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Ingresar con ID Uruguay'),
                ),
                if (state.mensajeError case final mensaje?) ...[
                  const SizedBox(height: Dimens.paddingM),
                  Text(
                    mensaje,
                    textAlign: TextAlign.center,
                    style: tema.textTheme.bodyMedium?.copyWith(
                      color: tema.colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Isotipo (la caja en movimiento) y "carga.uy" con el dominio resaltado,
/// como en el encabezado de la web. En tema oscuro va la variante clara.
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final oscuro = tema.brightness == Brightness.dark;
    final estilo = tema.textTheme.headlineLarge?.copyWith(
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      color: tema.colorScheme.primary,
    );

    return Semantics(
      label: 'carga.uy',
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            oscuro
                ? 'assets/logo/isotipo_oscuro.png'
                : 'assets/logo/isotipo.png',
            width: 72,
            height: 72,
          ),
          const SizedBox(width: Dimens.paddingS),
          Text.rich(
            TextSpan(
              text: 'carga',
              children: [
                TextSpan(
                  text: '.uy',
                  style: TextStyle(color: tema.colorScheme.secondary),
                ),
              ],
            ),
            style: estilo,
          ),
        ],
      ),
    );
  }
}
