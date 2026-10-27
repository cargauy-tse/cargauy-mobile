import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_evento.dart';
import '../../core/themes/dimens.dart';
import 'marcadores_eventos.dart';
import 'tarjeta_eventos.dart';

/// Qué significa cada color de los eventos del mapa. Muestra solo los tipos
/// de [tipos]; carga y descarga van en una fila porque comparten color.
class LeyendaEventosMapa extends StatelessWidget {
  const LeyendaEventosMapa({super.key, required this.tipos});

  final Set<TipoEvento> tipos;

  @override
  Widget build(BuildContext context) {
    final estilo = Theme.of(context).textTheme.bodySmall;
    final hayCarga = tipos.contains(TipoEvento.carga);
    final hayDescarga = tipos.contains(TipoEvento.descarga);
    final filas = [
      if (tipos.contains(TipoEvento.inicio))
        (TipoEvento.inicio, nombreTipoEvento(TipoEvento.inicio)),
      if (hayCarga && hayDescarga)
        (TipoEvento.carga, 'Carga / descarga')
      else if (hayCarga)
        (TipoEvento.carga, nombreTipoEvento(TipoEvento.carga))
      else if (hayDescarga)
        (TipoEvento.descarga, nombreTipoEvento(TipoEvento.descarga)),
      if (tipos.contains(TipoEvento.incidente))
        (TipoEvento.incidente, nombreTipoEvento(TipoEvento.incidente)),
      if (tipos.contains(TipoEvento.fin))
        (TipoEvento.fin, nombreTipoEvento(TipoEvento.fin)),
    ];

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(Dimens.paddingS),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Dimens.paddingXs,
          children: [
            for (final (tipo, nombre) in filas)
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: Dimens.paddingS,
                children: [
                  PuntoEvento(tipo: tipo),
                  Text(nombre, style: estilo),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
