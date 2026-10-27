import 'package:material_ui/material_ui.dart';

import '../../core/themes/dimens.dart';

/// La guía no está en la base local: se desasignó o dejó de estar vigente.
class GuiaNoDisponible extends StatelessWidget {
  const GuiaNoDisponible({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final color = tema.colorScheme.onSurfaceVariant;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.description_outlined, size: 48, color: color),
            const SizedBox(height: Dimens.paddingS),
            Text(
              'Esta guía ya no está asignada',
              textAlign: TextAlign.center,
              style: tema.textTheme.bodyLarge?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
