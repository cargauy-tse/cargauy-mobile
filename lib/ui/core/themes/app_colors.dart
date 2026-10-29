import 'package:material_ui/material_ui.dart';

/// Brand palette, taken from the web frontend's Mantine theme (gub.uy colors).
///
/// Only the shades actually used by the app are listed. The Mantine shade
/// index is noted next to each one.
abstract final class AppColors {
  // Azul institucional de gub.uy
  static const primary = Color(0xFF25418E); // primary.6
  static const primaryLight = Color(0xFF7891D1); // primary.3
  static const primaryDark = Color(0xFF162755); // primary.8, Mantine `black`

  // Celeste de gub.uy
  static const secondary = Color(0xFF0099FF); // secondary.6
  static const secondaryLight = Color(0xFF63B2FF); // secondary.3

  // Más apagado que el red.6 del web (#FF0000), que en pantalla encandila.
  static const error = Color(0xFFD62828);
  static const warning = Color(0xFFF3A303); // yellow.6
  static const warningLight = Color(0xFFFFF3D6); // yellow.0
  static const warningDark = Color(0xFF7A5200); // texto sobre warningLight
  static const success = Color(0xFF28A745); // green.6

  // Tipos de evento del viaje, como en el detalle de guía del web. teal,
  // orange y grape no están en el tema del web: son los de Mantine por
  // defecto.
  static const teal = Color(0xFF12B886); // teal.6
  static const orange = Color(0xFFFD7E14); // orange.6
  static const grape = Color(0xFFBE4BDB); // grape.6

  static const gray50 = Color(0xFFF9F9F9); // gray.0
  static const gray100 = Color(0xFFF3F3F3); // gray.1
  static const gray200 = Color(0xFFE2E9F1); // gray.2
  static const gray400 = Color(0xFFBFC5CC); // gray.4
  static const gray600 = Color(0xFF7A828B); // gray.6

  static const white = Color(0xFFFFFFFF);
}
