import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_guia.dart';
import '../../core/themes/app_theme.dart';
import '../../core/themes/dimens.dart';

/// Estado de la guía como etiqueta con fondo tenue.
class EtiquetaEstadoGuia extends StatelessWidget {
  const EtiquetaEstadoGuia(
    this.estado, {
    super.key,
    this.sobreEncabezado = false,
  });

  final EstadoGuia estado;

  /// Para mostrarla sobre el color del AppBar (primario en el tema claro):
  /// los colores de estado no se leerían, así que usa el color del texto del
  /// AppBar.
  final bool sobreEncabezado;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final estados = tema.extension<AppStatusColors>()!;
    final sobreAppBar = tema.appBarTheme.foregroundColor ?? colores.onPrimary;
    final (fondo, texto) = sobreEncabezado
        ? (sobreAppBar.withValues(alpha: 0.2), sobreAppBar)
        : switch (estado) {
            EstadoGuia.enCurso => (
              colores.primary.withValues(alpha: 0.1),
              colores.primary,
            ),
            EstadoGuia.pendiente => (
              estados.warningContainer,
              estados.onWarningContainer,
            ),
            EstadoGuia.noRealizada => (
              colores.errorContainer,
              colores.onErrorContainer,
            ),
            EstadoGuia.incompleta || EstadoGuia.finalizada => (
              colores.surfaceContainerHighest,
              colores.onSurfaceVariant,
            ),
          };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: const BorderRadius.all(Radius.circular(Dimens.radius)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.paddingS,
          vertical: Dimens.paddingXs,
        ),
        child: Text(
          nombreEstado(estado),
          style: tema.textTheme.labelLarge?.copyWith(
            color: texto,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

String nombreEstado(EstadoGuia estado) => switch (estado) {
  EstadoGuia.incompleta => 'Incompleta',
  EstadoGuia.pendiente => 'Pendiente',
  EstadoGuia.noRealizada => 'No realizada',
  EstadoGuia.enCurso => 'En viaje',
  EstadoGuia.finalizada => 'Finalizada',
};
