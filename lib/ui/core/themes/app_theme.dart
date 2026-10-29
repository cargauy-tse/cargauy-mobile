import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_evento.dart';
import 'app_colors.dart';
import 'dimens.dart';

/// App-wide Material 3 theme.
///
/// Mirrors the look of the web frontend (gub.uy palette, Open Sans body,
/// Sora headings, small radii) while staying close to Material defaults.
abstract final class AppTheme {
  static const _bodyFont = 'OpenSans';
  static const _headingFont = 'Sora';

  static ThemeData get light => _build(
    ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    ).copyWith(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      error: AppColors.error,
      surface: AppColors.white,
      onSurface: AppColors.primaryDark,
      outline: AppColors.gray400,
      outlineVariant: AppColors.gray200,
    ),
    const AppStatusColors(
      success: AppColors.success,
      warning: AppColors.warning,
      warningContainer: AppColors.warningLight,
      onWarningContainer: AppColors.warningDark,
    ),
  );

  static ThemeData get dark => _build(
    ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    ).copyWith(
      primary: AppColors.primaryLight,
      secondary: AppColors.secondaryLight,
    ),
    const AppStatusColors(
      success: AppColors.success,
      warning: AppColors.warning,
      warningContainer: AppColors.warningDark,
      onWarningContainer: AppColors.warningLight,
    ),
  );

  // Los mismos en los dos temas: se ven sobre el mapa, que siempre es claro.
  static const _eventColors = AppEventColors(
    inicio: AppColors.teal,
    // Ni el primario ni el celeste: se confundirían con la ruta y con el
    // punto de la ubicación del dispositivo.
    cargaDescarga: AppColors.grape,
    incidente: AppColors.orange,
    fin: AppColors.gray600,
    contorno: AppColors.white,
  );

  static ThemeData _build(ColorScheme colors, AppStatusColors statusColors) {
    final base = ThemeData(colorScheme: colors, fontFamily: _bodyFont);
    const shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(Dimens.radius)),
    );
    final buttonStyle = ButtonStyle(shape: WidgetStateProperty.all(shape));
    final isLight = colors.brightness == Brightness.light;

    return base.copyWith(
      textTheme: _withHeadingFont(base.textTheme),
      extensions: [statusColors, _eventColors],
      // Fondo gris para que resalten las tarjetas y secciones blancas.
      scaffoldBackgroundColor: colors.surfaceContainerLow,
      appBarTheme: AppBarThemeData(
        backgroundColor: isLight ? colors.primary : colors.surface,
        foregroundColor: isLight ? colors.onPrimary : colors.onSurface,
      ),
      filledButtonTheme: FilledButtonThemeData(style: buttonStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle),
      textButtonTheme: TextButtonThemeData(style: buttonStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyle),
      inputDecorationTheme: InputDecorationThemeData(
        border: _inputBorder(colors.outline),
        enabledBorder: _inputBorder(colors.outline),
        focusedBorder: _inputBorder(colors.primary, width: 2),
        errorBorder: _inputBorder(colors.error),
        focusedErrorBorder: _inputBorder(colors.error, width: 2),
      ),
      // Barra plana como la del web: indicador con el radio de Mantine y la
      // pestaña activa resaltada en el color primario.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
        indicatorColor: colors.primary.withValues(alpha: isLight ? 0.1 : 0.2),
        indicatorShape: shape,
        iconTheme: WidgetStateProperty.resolveWith(
          (estados) => IconThemeData(
            color: estados.contains(WidgetState.selected)
                ? colors.primary
                : colors.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (estados) => base.textTheme.labelMedium?.copyWith(
            color: estados.contains(WidgetState.selected)
                ? colors.primary
                : colors.onSurfaceVariant,
            fontWeight: estados.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(Dimens.radius)),
          side: BorderSide(color: colors.outlineVariant),
        ),
      ),
      dialogTheme: const DialogThemeData(shape: shape),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        dragHandleColor: colors.outlineVariant,
      ),
      // Desplegables como el Select de Mantine: panel blanco con borde, y la
      // opción activa en el color primario (igual que en el selector de
      // empresa), en vez del gris y el fondo tintado de Material 3.
      dropdownMenuTheme: DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(colors.surface),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(2),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: Dimens.paddingXs),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: const BorderRadius.all(
                Radius.circular(Dimens.radius),
              ),
              side: BorderSide(color: colors.outlineVariant),
            ),
          ),
        ),
      ),
      // `DropdownMenu` marca la opción activa con el estado `focused`.
      menuButtonTheme: MenuButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (estados) => estados.contains(WidgetState.focused)
                ? colors.primary.withValues(alpha: isLight ? 0.08 : 0.2)
                : Colors.transparent,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (estados) => estados.contains(WidgetState.focused)
                ? colors.primary
                : colors.onSurface,
          ),
          overlayColor: WidgetStatePropertyAll(
            colors.primary.withValues(alpha: 0.08),
          ),
        ),
      ),
    );
  }

  static TextTheme _withHeadingFont(TextTheme t) {
    TextStyle? heading(TextStyle? s) => s?.copyWith(fontFamily: _headingFont);
    return t.copyWith(
      displayLarge: heading(t.displayLarge),
      displayMedium: heading(t.displayMedium),
      displaySmall: heading(t.displaySmall),
      headlineLarge: heading(t.headlineLarge),
      headlineMedium: heading(t.headlineMedium),
      headlineSmall: heading(t.headlineSmall),
      titleLarge: heading(t.titleLarge),
      titleMedium: heading(t.titleMedium),
      titleSmall: heading(t.titleSmall),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(Dimens.radius)),
        borderSide: BorderSide(color: color, width: width),
      );
}

/// Status colors that have no slot in [ColorScheme].
///
/// Usage: `Theme.of(context).extension<AppStatusColors>()!.success`.
@immutable
class AppStatusColors extends ThemeExtension<AppStatusColors> {
  const AppStatusColors({
    required this.success,
    required this.warning,
    required this.warningContainer,
    required this.onWarningContainer,
  });

  final Color success;
  final Color warning;

  /// Fondo de etiquetas de advertencia, con [onWarningContainer] para el
  /// texto ([warning] no se lee sobre fondo claro).
  final Color warningContainer;
  final Color onWarningContainer;

  @override
  AppStatusColors copyWith({
    Color? success,
    Color? warning,
    Color? warningContainer,
    Color? onWarningContainer,
  }) => AppStatusColors(
    success: success ?? this.success,
    warning: warning ?? this.warning,
    warningContainer: warningContainer ?? this.warningContainer,
    onWarningContainer: onWarningContainer ?? this.onWarningContainer,
  );

  @override
  AppStatusColors lerp(AppStatusColors? other, double t) {
    if (other == null) return this;
    return AppStatusColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
    );
  }
}

/// Color de cada tipo de evento del viaje, los mismos que en el web.
///
/// Usage: `Theme.of(context).extension<AppEventColors>()!.de(tipo)`.
@immutable
class AppEventColors extends ThemeExtension<AppEventColors> {
  const AppEventColors({
    required this.inicio,
    required this.cargaDescarga,
    required this.incidente,
    required this.fin,
    required this.contorno,
  });

  final Color inicio;

  /// Carga y descarga comparten color.
  final Color cargaDescarga;
  final Color incidente;
  final Color fin;

  /// Borde de los puntos, para que se distingan sobre el mapa.
  final Color contorno;

  Color de(TipoEvento tipo) => switch (tipo) {
    TipoEvento.inicio => inicio,
    TipoEvento.carga || TipoEvento.descarga => cargaDescarga,
    TipoEvento.incidente => incidente,
    TipoEvento.fin => fin,
  };

  @override
  AppEventColors copyWith({
    Color? inicio,
    Color? cargaDescarga,
    Color? incidente,
    Color? fin,
    Color? contorno,
  }) => AppEventColors(
    inicio: inicio ?? this.inicio,
    cargaDescarga: cargaDescarga ?? this.cargaDescarga,
    incidente: incidente ?? this.incidente,
    fin: fin ?? this.fin,
    contorno: contorno ?? this.contorno,
  );

  @override
  AppEventColors lerp(AppEventColors? other, double t) {
    if (other == null) return this;
    return AppEventColors(
      inicio: Color.lerp(inicio, other.inicio, t)!,
      cargaDescarga: Color.lerp(cargaDescarga, other.cargaDescarga, t)!,
      incidente: Color.lerp(incidente, other.incidente, t)!,
      fin: Color.lerp(fin, other.fin, t)!,
      contorno: Color.lerp(contorno, other.contorno, t)!,
    );
  }
}
