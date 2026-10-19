import 'package:material_ui/material_ui.dart';

import '../themes/dimens.dart';

/// Borde de trazos alrededor de [child], con las esquinas del tema.
class BordePunteado extends StatelessWidget {
  const BordePunteado({super.key, required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(foregroundPainter: _PintorBorde(color), child: child);
}

class _PintorBorde extends CustomPainter {
  const _PintorBorde(this.color);

  final Color color;

  static const _grosor = 1.5;
  static const _trazo = 5.0;
  static const _espacio = 4.0;

  @override
  void paint(Canvas canvas, Size size) {
    final contorno = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(_grosor / 2),
          const Radius.circular(Dimens.radius),
        ),
      );
    final pincel = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _grosor;
    for (final tramo in contorno.computeMetrics()) {
      for (var d = 0.0; d < tramo.length; d += _trazo + _espacio) {
        canvas.drawPath(tramo.extractPath(d, d + _trazo), pincel);
      }
    }
  }

  @override
  bool shouldRepaint(_PintorBorde anterior) => anterior.color != color;
}
