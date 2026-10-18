import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/enums_guia.dart';
import '../../../domain/models/guia.dart';
import '../../../domain/models/vehiculo.dart';
import '../../../utils/formato_fecha.dart';
import '../../../utils/formato_peso.dart';
import '../../core/themes/dimens.dart';
import '../../core/widgets/loading_view.dart';
import '../../core/widgets/titulo_seccion.dart';
import '../view_models/detalle_guia_view_model.dart';
import 'etiqueta_estado_guia.dart';
import 'hoja_registrar_evento.dart';
import 'numero_guia.dart';

class PantallaDetalleGuia extends ConsumerWidget {
  const PantallaDetalleGuia({super.key, required this.guiaId});

  final String guiaId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(detalleGuiaViewModelProvider(guiaId));
    final viewModel = ref.read(detalleGuiaViewModelProvider(guiaId).notifier);
    final guia = state.guia;

    final appBar = AppBar(
      title: const Text('Detalle de guía'),
      centerTitle: true,
      // Se continúa con el encabezado, del mismo color.
      scrolledUnderElevation: 0,
    );
    if (guia == null) {
      return Scaffold(
        appBar: appBar,
        body: state.guiaLeida ? const _GuiaNoDisponible() : const LoadingView(),
      );
    }

    Future<void> abrirMapas() async {
      final abierto = await viewModel.abrirRutaEnMapas();
      if (!abierto && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir la app de mapas')),
        );
      }
    }

    return Scaffold(
      appBar: appBar,
      body: ListView(
        children: [
          _Encabezado(guia),
          Padding(
            padding: const EdgeInsets.all(Dimens.paddingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const TituloSeccion('Recorrido'),
                _TarjetaRecorrido(guia, alVerRuta: abrirMapas),
                const SizedBox(height: Dimens.paddingL),
                const TituloSeccion('Carga'),
                _TarjetaCarga(guia),
                const SizedBox(height: Dimens.paddingL),
                const TituloSeccion('Vehículo'),
                _TarjetaVehiculo(
                  estado: state.estadoVehiculo,
                  vehiculo: state.vehiculo,
                  alReintentar: viewModel.refrescarVehiculo,
                ),
              ],
            ),
          ),
        ],
      ),
      // Solo durante el viaje se registran eventos.
      bottomNavigationBar: guia.estado == EstadoGuia.enCurso
          ? _AccionesViaje(
              alRegistrarEvento: () =>
                  mostrarHojaRegistrarEvento(context, guia),
              // TODO(eventos): registrar el fin del viaje.
              alFinalizar: () {},
            )
          : null,
    );
  }
}

/// Número, estado y emisión de la guía, sobre el color del AppBar.
class _Encabezado extends StatelessWidget {
  const _Encabezado(this.guia);

  final Guia guia;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final fondo = tema.appBarTheme.backgroundColor ?? tema.colorScheme.primary;
    final texto =
        tema.appBarTheme.foregroundColor ?? tema.colorScheme.onPrimary;
    final tenue = texto.withValues(alpha: 0.8);

    return ColoredBox(
      color: fondo,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Dimens.paddingM,
          Dimens.paddingS,
          Dimens.paddingM,
          Dimens.paddingL,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Guía N.º',
              style: tema.textTheme.bodyMedium?.copyWith(color: tenue),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    numeroGuia(guia.id),
                    style: tema.textTheme.headlineMedium?.copyWith(
                      color: texto,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: Dimens.paddingS),
                EtiquetaEstadoGuia(guia.estado, sobreEncabezado: true),
              ],
            ),
            const SizedBox(height: Dimens.paddingXs),
            Text(
              'Emitida ${formatearFechaHora(guia.creado)}',
              style: tema.textTheme.bodyMedium?.copyWith(color: tenue),
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaRecorrido extends StatelessWidget {
  const _TarjetaRecorrido(this.guia, {required this.alVerRuta});

  final Guia guia;
  final VoidCallback alVerRuta;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(Dimens.paddingM),
            child: _Recorrido(origen: guia.origen, destino: guia.destino),
          ),
          const Divider(height: 1),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // TODO(guias): calcular la distancia del recorrido.
                const Expanded(
                  child: _Celda(etiqueta: 'Distancia', valor: '—'),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: _Celda(
                    etiqueta: 'Salida',
                    valor: formatearFecha(guia.fecha, DateTime.now()),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(Dimens.paddingM),
            child: OutlinedButton.icon(
              onPressed: alVerRuta,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(Dimens.alturaBoton),
              ),
              icon: const Icon(Icons.near_me_outlined),
              label: const Text('Ver ruta en Mapas'),
            ),
          ),
        ],
      ),
    );
  }
}

/// Origen y destino unidos por una línea, con un marcador de ubicación en cada
/// extremo.
class _Recorrido extends StatelessWidget {
  const _Recorrido({required this.origen, required this.destino});

  final String origen;
  final String destino;

  static const _marcador = 16.0;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final etiqueta = tema.textTheme.bodySmall?.copyWith(
      color: colores.onSurfaceVariant,
    );
    final nombre = tema.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
    // Centra cada marcador en el nombre, que va debajo de su etiqueta.
    final alturaEtiqueta =
        (etiqueta?.fontSize ?? 12) * (etiqueta?.height ?? 1.5);
    final alturaNombre = (nombre?.fontSize ?? 16) * (nombre?.height ?? 1.5);
    final margen = (alturaNombre - _marcador) / 2;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: alturaEtiqueta + margen,
              bottom: margen,
            ),
            child: Column(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: _marcador,
                  color: colores.primary,
                ),
                Expanded(
                  child: VerticalDivider(
                    width: _marcador,
                    thickness: 2.5,
                    color: colores.primary,
                  ),
                ),
                Icon(
                  Icons.location_on,
                  size: _marcador,
                  color: colores.primary,
                ),
              ],
            ),
          ),
          const SizedBox(width: Dimens.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Origen', style: etiqueta),
                Text(origen, style: nombre),
                const SizedBox(height: Dimens.paddingL),
                Text('Destino', style: etiqueta),
                Text(destino, style: nombre),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Celda extends StatelessWidget {
  const _Celda({required this.etiqueta, required this.valor});

  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(Dimens.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            etiqueta,
            style: tema.textTheme.bodySmall?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            valor,
            style: tema.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TarjetaCarga extends StatelessWidget {
  const _TarjetaCarga(this.guia);

  final Guia guia;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          _FilaDato(
            icono: Icons.view_in_ar_outlined,
            etiqueta: 'Mercadería',
            valor: _nombreTipoCarga(guia.tipoCarga),
          ),
          const Divider(height: 1),
          _FilaDato(
            icono: Icons.scale_outlined,
            etiqueta: 'Peso bruto',
            valor: formatearPeso(guia.pesoCarga),
          ),
        ],
      ),
    );
  }
}

String _nombreTipoCarga(TipoCarga tipo) => switch (tipo) {
  TipoCarga.general => 'Carga general',
  TipoCarga.granel => 'Carga a granel',
  TipoCarga.refrigerada => 'Carga refrigerada',
  TipoCarga.peligrosa => 'Carga peligrosa',
};

class _TarjetaVehiculo extends StatelessWidget {
  const _TarjetaVehiculo({
    required this.estado,
    required this.vehiculo,
    required this.alReintentar,
  });

  final EstadoVehiculo estado;
  final Vehiculo? vehiculo;
  final VoidCallback alReintentar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final tenue = tema.textTheme.bodyLarge?.copyWith(
      color: colores.onSurfaceVariant,
    );

    final contenido = switch (estado) {
      EstadoVehiculo.disponible => _FilaDato(
        icono: Icons.local_shipping_outlined,
        etiqueta: '${vehiculo!.marca} ${vehiculo!.modelo}',
        valor: 'Matrícula ${vehiculo!.matricula}',
      ),
      EstadoVehiculo.sinAsignar => _FilaDato(
        icono: Icons.local_shipping_outlined,
        valor: 'Sin vehículo asignado',
        estiloValor: tenue,
      ),
      EstadoVehiculo.cargando => const _FilaDato(
        icono: Icons.local_shipping_outlined,
        valor: 'Cargando vehículo…',
        cargando: true,
      ),
      EstadoVehiculo.noDisponible => _FilaDato(
        icono: Icons.cloud_off_outlined,
        valor: 'Información no disponible',
        estiloValor: tenue,
        accion: TextButton(
          onPressed: alReintentar,
          child: const Text('Reintentar'),
        ),
      ),
    };
    return Card(margin: EdgeInsets.zero, child: contenido);
  }
}

/// Ícono a la izquierda y un dato con su etiqueta opcional encima.
class _FilaDato extends StatelessWidget {
  const _FilaDato({
    required this.icono,
    this.etiqueta,
    required this.valor,
    this.estiloValor,
    this.cargando = false,
    this.accion,
  });

  final IconData icono;
  final String? etiqueta;
  final String valor;
  final TextStyle? estiloValor;

  /// Muestra un indicador de progreso en vez del ícono.
  final bool cargando;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    return Padding(
      padding: const EdgeInsets.all(Dimens.paddingM),
      child: Row(
        children: [
          SizedBox.square(
            dimension: Dimens.paddingL,
            child: cargando
                ? const Padding(
                    padding: EdgeInsets.all(Dimens.paddingXs),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(icono, color: colores.primary),
          ),
          const SizedBox(width: Dimens.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (etiqueta case final etiqueta?)
                  Text(
                    etiqueta,
                    style: tema.textTheme.bodyMedium?.copyWith(
                      color: colores.onSurfaceVariant,
                    ),
                  ),
                Text(
                  valor,
                  style:
                      estiloValor ??
                      tema.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
          ?accion,
        ],
      ),
    );
  }
}

class _AccionesViaje extends StatelessWidget {
  const _AccionesViaje({
    required this.alRegistrarEvento,
    required this.alFinalizar,
  });

  final VoidCallback alRegistrarEvento;
  final VoidCallback alFinalizar;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    const tamanio = Size.fromHeight(Dimens.alturaBoton);
    return DecoratedBox(
      // Sombra hacia arriba, como la barra de navegación principal.
      decoration: BoxDecoration(
        color: colores.surface,
        boxShadow: [
          BoxShadow(
            color: colores.shadow.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(Dimens.paddingM),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton.icon(
                onPressed: alRegistrarEvento,
                style: OutlinedButton.styleFrom(minimumSize: tamanio),
                icon: const Icon(Icons.add_box_outlined),
                label: const Text('Registrar evento'),
              ),
              const SizedBox(height: Dimens.paddingS),
              FilledButton.icon(
                onPressed: alFinalizar,
                style: FilledButton.styleFrom(minimumSize: tamanio),
                icon: const Icon(Icons.outlined_flag),
                label: const Text('Finalizar viaje'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuiaNoDisponible extends StatelessWidget {
  const _GuiaNoDisponible();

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
