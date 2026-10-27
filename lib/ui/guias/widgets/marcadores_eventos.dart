import 'dart:ui' as ui;

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_evento.dart';
import '../../core/themes/app_theme.dart';

/// Diámetro de los puntos de los eventos en el mapa y en la leyenda.
const diametroPuntoEvento = 16.0;

/// Ancho del borde de los puntos.
const _bordePunto = 2.0;

/// Un punto del color de cada tipo de evento, para usar como ícono de los
/// marcadores. [escala] es la densidad de la pantalla, para que se vean
/// nítidos.
Future<Map<TipoEvento, BitmapDescriptor>> crearMarcadoresEventos(
  AppEventColors colores,
  double escala,
) async {
  final iconos = await Future.wait([
    for (final tipo in TipoEvento.values)
      _punto(colores.de(tipo), colores.contorno, escala),
  ]);
  return Map.fromIterables(TipoEvento.values, iconos);
}

Future<BitmapDescriptor> _punto(
  Color color,
  Color contorno,
  double escala,
) async {
  final lado = (diametroPuntoEvento * escala).ceil();
  final radio = lado / 2;
  final centro = Offset(radio, radio);
  final grabador = ui.PictureRecorder();
  Canvas(grabador)
    ..drawCircle(centro, radio, Paint()..color = contorno)
    ..drawCircle(centro, radio - _bordePunto * escala, Paint()..color = color);
  final imagen = await grabador.endRecording().toImage(lado, lado);
  try {
    final bytes = await imagen.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.bytes(
      bytes!.buffer.asUint8List(),
      imagePixelRatio: escala,
    );
  } finally {
    imagen.dispose();
  }
}

/// Punto como los del mapa, para la leyenda.
class PuntoEvento extends StatelessWidget {
  const PuntoEvento({super.key, required this.tipo});

  final TipoEvento tipo;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).extension<AppEventColors>()!;
    return Container(
      width: diametroPuntoEvento,
      height: diametroPuntoEvento,
      decoration: BoxDecoration(
        color: colores.de(tipo),
        shape: BoxShape.circle,
        border: Border.all(color: colores.contorno, width: _bordePunto),
      ),
    );
  }
}
