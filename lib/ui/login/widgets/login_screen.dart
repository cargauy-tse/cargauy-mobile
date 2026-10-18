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
                Text(
                  'CargaUY',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: tema.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: Dimens.paddingS),
                Text(
                  'Ingresá con tu cuenta de ID Uruguay para comenzar.',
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
