import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_evento.dart';
import '../../../domain/models/evento_viaje.dart';
import '../../../utils/formato_fecha.dart';
import '../../../utils/formato_peso.dart';
import '../../core/themes/dimens.dart';

/// Eventos del viaje en orden cronológico, con su estado de envío.
class TarjetaEventos extends StatelessWidget {
  const TarjetaEventos({
    super.key,
    required this.eventos,
    required this.alDescartar,
  });

  final List<EventoViaje> eventos;

  /// Con el id de un evento rechazado.
  final ValueChanged<String> alDescartar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    if (eventos.isEmpty) {
      return Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(Dimens.paddingM),
          child: Text(
            'Todavía no hay eventos registrados',
            style: tema.textTheme.bodyLarge?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          for (final (i, evento) in eventos.indexed) ...[
            if (i > 0) const Divider(height: 1),
            _FilaEvento(evento, alDescartar: () => alDescartar(evento.id)),
          ],
        ],
      ),
    );
  }
}

class _FilaEvento extends StatelessWidget {
  const _FilaEvento(this.evento, {required this.alDescartar});

  final EventoViaje evento;
  final VoidCallback alDescartar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final tenue = tema.textTheme.bodyMedium?.copyWith(
      color: colores.onSurfaceVariant,
    );
    final rechazo = evento.rechazo;
    final rechazado = evento.estadoEnvio == EstadoEnvioEvento.rechazado;
    final detalle = _detalle(evento);

    return Padding(
      padding: const EdgeInsets.all(Dimens.paddingM),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            rechazado ? Icons.error_outline : _icono(evento.tipo),
            color: rechazado ? colores.error : colores.primary,
          ),
          const SizedBox(width: Dimens.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nombreTipoEvento(evento.tipo),
                  style: tema.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (detalle != null)
                  Text(
                    detalle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: tema.textTheme.bodyMedium,
                  ),
                Text(formatearFechaHora(evento.timestamp), style: tenue),
                if (evento.estadoEnvio == EstadoEnvioEvento.pendiente)
                  Padding(
                    padding: const EdgeInsets.only(top: Dimens.paddingXs),
                    child: Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 16,
                          color: colores.onSurfaceVariant,
                        ),
                        const SizedBox(width: Dimens.paddingXs),
                        Text('Pendiente de envío', style: tenue),
                      ],
                    ),
                  ),
                if (rechazado)
                  Padding(
                    padding: const EdgeInsets.only(top: Dimens.paddingXs),
                    child: Text(
                      'No se envió: '
                      '${mensajeRechazo(rechazo ?? TipoRechazoEvento.desconocido)}',
                      style: tema.textTheme.bodyMedium?.copyWith(
                        color: colores.error,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (rechazado)
            TextButton(onPressed: alDescartar, child: const Text('Descartar')),
        ],
      ),
    );
  }
}

String nombreTipoEvento(TipoEvento tipo) => switch (tipo) {
  TipoEvento.inicio => 'Inicio del viaje',
  TipoEvento.carga => 'Carga',
  TipoEvento.descarga => 'Descarga',
  TipoEvento.incidente => 'Incidente',
  TipoEvento.fin => 'Fin del viaje',
};

String mensajeRechazo(TipoRechazoEvento rechazo) => switch (rechazo) {
  TipoRechazoEvento.datosInvalidos => 'los datos no son válidos.',
  TipoRechazoEvento.fechaFutura =>
    'la hora del teléfono está adelantada. Revise la fecha y hora.',
  TipoRechazoEvento.guiaNoEncontrada => 'la guía ya no está asignada a usted.',
  TipoRechazoEvento.guiaIncompleta =>
    'la guía no tiene vehículo o chofer asignado.',
  TipoRechazoEvento.viajeYaIniciado => 'el viaje ya estaba iniciado.',
  TipoRechazoEvento.viajeNoIniciado => 'el viaje no estaba iniciado.',
  TipoRechazoEvento.viajeFinalizado => 'el viaje ya estaba finalizado.',
  TipoRechazoEvento.idEnUso => 'hubo un conflicto. Regístrelo de nuevo.',
  TipoRechazoEvento.archivoInvalido => 'alguna de las fotos no es válida.',
  TipoRechazoEvento.desconocido => 'el servidor no lo aceptó.',
};

IconData _icono(TipoEvento tipo) => switch (tipo) {
  TipoEvento.inicio => Icons.play_circle_outline,
  TipoEvento.carga => Icons.archive_outlined,
  TipoEvento.descarga => Icons.unarchive_outlined,
  TipoEvento.incidente => Icons.warning_amber_outlined,
  TipoEvento.fin => Icons.outlined_flag,
};

String? _detalle(EventoViaje evento) => switch (evento.tipo) {
  TipoEvento.carga || TipoEvento.descarga => switch (evento.peso) {
    final peso? => formatearPeso(peso),
    null => null,
  },
  TipoEvento.incidente => [
    ?evento.descripcion,
    if (evento.cantidadFotos == 1) '1 foto',
    if (evento.cantidadFotos > 1) '${evento.cantidadFotos} fotos',
  ].join(' · '),
  TipoEvento.fin =>
    evento.autogenerado == true ? 'Cerrado automáticamente' : null,
  TipoEvento.inicio => null,
};
