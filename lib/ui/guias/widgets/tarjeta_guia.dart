import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_guia.dart';
import '../../../domain/models/guia.dart';
import '../../../utils/formato_fecha.dart';
import '../../../utils/formato_peso.dart';
import '../../core/themes/dimens.dart';
import 'etiqueta_estado_guia.dart';
import 'numero_guia.dart';

class TarjetaGuia extends StatelessWidget {
  const TarjetaGuia(
    this.guia, {
    super.key,
    required this.ahora,
    required this.ruta,
  });

  final Guia guia;

  /// Detalle de la guía, en la pestaña de la lista.
  final String ruta;

  /// Para mostrar "Salida hoy" / "Salida mañana".
  final DateTime ahora;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final dia = formatearFecha(guia.fecha, ahora);

    return Card(
      margin: EdgeInsets.zero,
      // La guía en curso se resalta con el borde en el color primario.
      shape: guia.estado == EstadoGuia.enCurso
          ? RoundedRectangleBorder(
              borderRadius: const BorderRadius.all(
                Radius.circular(Dimens.radius),
              ),
              side: BorderSide(color: colores.primary, width: 1.5),
            )
          : null,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(ruta),
        child: Padding(
          padding: const EdgeInsets.all(Dimens.paddingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Guía N.º',
                          style: tema.textTheme.bodySmall?.copyWith(
                            color: colores.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          numeroGuia(guia.id),
                          style: tema.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Dimens.paddingS),
                  EtiquetaEstadoGuia(guia.estado),
                ],
              ),
              const SizedBox(height: Dimens.paddingM),
              _Recorrido(origen: guia.origen, destino: guia.destino),
              const Divider(height: Dimens.paddingL * 2),
              _Dato(
                icono: Icons.apartment_outlined,
                texto: guia.empresaNombre ?? 'Empresa',
                estilo: tema.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: Dimens.paddingS),
              Wrap(
                spacing: Dimens.paddingL,
                runSpacing: Dimens.paddingS,
                children: [
                  _Dato(
                    icono: Icons.calendar_today_outlined,
                    // "Salida hoy"; las fechas numéricas quedan igual.
                    texto: 'Salida ${dia[0].toLowerCase()}${dia.substring(1)}',
                  ),
                  _Dato(
                    icono: Icons.scale_outlined,
                    texto: formatearPeso(guia.pesoCarga),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Origen y destino unidos por una línea, con un marcador de ubicación en cada
/// extremo (como en el detalle).
class _Recorrido extends StatelessWidget {
  const _Recorrido({required this.origen, required this.destino});

  final String origen;
  final String destino;

  static const _marcador = 12.0;

  /// El ícono tiene aire alrededor del dibujo: más grande que el ancho de la
  /// línea para que se vea proporcionado.
  static const _pin = _marcador + Dimens.paddingXs;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final estilo = tema.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );
    // Centra cada marcador en la línea del nombre de su ciudad.
    final alturaLinea = (estilo?.fontSize ?? 16) * (estilo?.height ?? 1.5);
    final margenPin = (alturaLinea - _pin) / 2;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: margenPin),
            child: Column(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: _pin,
                  color: colores.primary,
                ),
                Expanded(
                  child: VerticalDivider(
                    width: _marcador,
                    thickness: 2,
                    color: colores.outlineVariant,
                  ),
                ),
                Icon(Icons.location_on, size: _pin, color: colores.primary),
              ],
            ),
          ),
          const SizedBox(width: Dimens.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(origen, style: estilo),
                const SizedBox(height: Dimens.paddingL),
                Text(destino, style: estilo),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato({required this.icono, required this.texto, this.estilo});

  final IconData icono;
  final String texto;
  final TextStyle? estilo;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icono, size: Dimens.paddingL, color: tema.colorScheme.primary),
        const SizedBox(width: Dimens.paddingS),
        Flexible(child: Text(texto, style: estilo ?? tema.textTheme.bodyLarge)),
      ],
    );
  }
}
