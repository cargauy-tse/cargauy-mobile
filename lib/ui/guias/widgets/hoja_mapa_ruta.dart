import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/coordenada.dart';
import '../../../domain/models/enums_evento.dart';
import '../../../domain/models/evento_viaje.dart';
import '../../../domain/models/guia.dart';
import '../../../domain/models/ruta_guia.dart';
import '../../../utils/formato_fecha.dart';
import '../../core/themes/app_theme.dart';
import '../../core/themes/dimens.dart';
import '../view_models/detalle_guia_view_model.dart';
import '../view_models/ubicacion_mapa_view_model.dart';
import 'guia_no_disponible.dart';
import 'leyenda_eventos_mapa.dart';
import 'marcadores_eventos.dart';
import 'tarjeta_eventos.dart';

/// Abre el mapa con la ruta esperada de la guía, encima del detalle.
Future<void> mostrarHojaMapaRuta(BuildContext context, String guiaId) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => HojaMapaRuta(guiaId: guiaId),
    );

/// Mapa con la ruta esperada de la guía y los eventos del viaje que tienen
/// ubicación, con una leyenda de sus colores. Sin ruta (guías anteriores a la
/// funcionalidad, o sin conexión la primera vez) muestra solo el origen y el
/// destino. Lee la guía, la ruta y los eventos del detalle, que se abre
/// debajo.
class HojaMapaRuta extends ConsumerStatefulWidget {
  const HojaMapaRuta({super.key, required this.guiaId});

  final String guiaId;

  @override
  ConsumerState<HojaMapaRuta> createState() => _HojaMapaRutaState();
}

class _HojaMapaRutaState extends ConsumerState<HojaMapaRuta> {
  /// Parte de la pantalla que ocupa el mapa.
  static const _altoRelativo = 0.75;

  /// Margen entre la ruta y los bordes al encuadrarla.
  static const _margenEncuadre = Dimens.paddingL * 2;

  /// Zoom si origen y destino coinciden y no hay ruta.
  static const _zoomPunto = 14.0;

  GoogleMapController? _mapa;

  /// Íconos de los eventos; hasta que se dibujan los eventos no se muestran.
  Map<TipoEvento, BitmapDescriptor>? _iconos;
  (AppEventColors, double)? _parametrosIconos;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final parametros = (
      Theme.of(context).extension<AppEventColors>()!,
      MediaQuery.devicePixelRatioOf(context),
    );
    if (parametros == _parametrosIconos) return;
    _parametrosIconos = parametros;
    unawaited(_cargarIconos(parametros));
  }

  Future<void> _cargarIconos((AppEventColors, double) parametros) async {
    final (colores, escala) = parametros;
    final iconos = await crearMarcadoresEventos(colores, escala);
    // Si cambiaron mientras se dibujaban, ya hay otros en camino.
    if (!mounted || parametros != _parametrosIconos) return;
    setState(() => _iconos = iconos);
  }

  @override
  void dispose() {
    _mapa?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = detalleGuiaViewModelProvider(widget.guiaId);
    final state = ref.watch(provider);
    // La ruta puede llegar (o cambiar) con el mapa ya abierto.
    ref.listen(provider.select((s) => s.ruta), (_, _) => _encuadrar());
    ref.listen(
      provider.select((s) => _eventosConUbicacion(s.eventos).length),
      (_, _) => _encuadrar(),
    );
    final guia = state.guia;
    final tema = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            Dimens.paddingL,
            0,
            Dimens.paddingS,
            Dimens.paddingS,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Ruta esperada',
                  style: tema.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: 'Cerrar',
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ),
        SizedBox(
          height: MediaQuery.sizeOf(context).height * _altoRelativo,
          child: guia == null
              ? const GuiaNoDisponible()
              : _mapaDe(guia, state.ruta, _eventosConUbicacion(state.eventos)),
        ),
      ],
    );
  }

  Widget _mapaDe(Guia guia, EstadoRuta ruta, List<EventoViaje> eventos) {
    final puntos = switch (ruta) {
      RutaDisponible(:final ruta) => [for (final p in ruta.puntos) p.aLatLng()],
      _ => const <LatLng>[],
    };
    final iconos = _iconos;
    final visibles = iconos == null ? const <EventoViaje>[] : eventos;
    return Stack(
      children: [
        _googleMap(guia, puntos, visibles, iconos),
        if (visibles.isNotEmpty)
          Positioned(
            top: Dimens.paddingS,
            left: Dimens.paddingS,
            child: LeyendaEventosMapa(
              tipos: {for (final e in visibles) e.tipo},
            ),
          ),
      ],
    );
  }

  Widget _googleMap(
    Guia guia,
    List<LatLng> puntos,
    List<EventoViaje> eventos,
    Map<TipoEvento, BitmapDescriptor>? iconos,
  ) {
    // Sin permiso el mapa no la muestra; hasta tenerlo no se activa.
    final conUbicacion = ref.watch(ubicacionEnMapaProvider).value ?? false;
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: guia.ubicacionOrigen.aLatLng(),
        zoom: _zoomPunto,
      ),
      // Que los arrastres muevan el mapa y no la hoja.
      gestureRecognizers: {
        Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
      },
      // Para que el logo de Google no quede bajo el indicador de inicio.
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewPaddingOf(context).bottom,
      ),
      zoomControlsEnabled: false,
      myLocationEnabled: conUbicacion,
      myLocationButtonEnabled: conUbicacion,
      mapToolbarEnabled: false,
      onMapCreated: (controlador) {
        _mapa = controlador;
        _encuadrar();
      },
      markers: {
        Marker(
          markerId: const MarkerId('origen'),
          position: guia.ubicacionOrigen.aLatLng(),
          infoWindow: InfoWindow(title: 'Origen', snippet: guia.origen),
        ),
        Marker(
          markerId: const MarkerId('destino'),
          position: guia.ubicacionDestino.aLatLng(),
          infoWindow: InfoWindow(title: 'Destino', snippet: guia.destino),
        ),
        if (iconos != null)
          for (final evento in eventos)
            Marker(
              markerId: MarkerId('evento-${evento.id}'),
              position: evento.ubicacion!.aLatLng(),
              icon: iconos[evento.tipo]!,
              anchor: const Offset(0.5, 0.5),
              // Sobre los de origen y destino, para poder tocarlos.
              zIndexInt: 1,
              infoWindow: InfoWindow(
                title: nombreTipoEvento(evento.tipo),
                snippet: formatearFechaHora(evento.timestamp),
              ),
            ),
      },
      polylines: {
        if (puntos.isNotEmpty)
          Polyline(
            polylineId: const PolylineId('ruta-esperada'),
            points: puntos,
            width: 5,
            color: Theme.of(context).colorScheme.primary,
          ),
      },
    );
  }

  /// Ajusta la cámara para que se vean la ruta, el origen, el destino y los
  /// eventos.
  void _encuadrar() {
    final mapa = _mapa;
    final state = ref.read(detalleGuiaViewModelProvider(widget.guiaId));
    final guia = state.guia;
    if (mapa == null || guia == null) return;
    final puntos = [
      guia.ubicacionOrigen,
      guia.ubicacionDestino,
      if (state.ruta case RutaDisponible(:final ruta)) ...ruta.puntos,
      for (final e in _eventosConUbicacion(state.eventos)) e.ubicacion!,
    ];
    final limites = _limites(puntos);
    mapa.animateCamera(
      limites.southwest == limites.northeast
          ? CameraUpdate.newLatLngZoom(limites.southwest, _zoomPunto)
          : CameraUpdate.newLatLngBounds(limites, _margenEncuadre),
    );
  }

  /// Los rechazados no ocurrieron para el backend; los pendientes sí se
  /// muestran.
  static List<EventoViaje> _eventosConUbicacion(List<EventoViaje> eventos) => [
    for (final e in eventos)
      if (e.ubicacion != null && e.estadoEnvio != EstadoEnvioEvento.rechazado)
        e,
  ];

  static LatLngBounds _limites(List<Coordenada> puntos) {
    var sur = puntos.first.latitud;
    var norte = sur;
    var oeste = puntos.first.longitud;
    var este = oeste;
    for (final p in puntos.skip(1)) {
      sur = math.min(sur, p.latitud);
      norte = math.max(norte, p.latitud);
      oeste = math.min(oeste, p.longitud);
      este = math.max(este, p.longitud);
    }
    return LatLngBounds(
      southwest: LatLng(sur, oeste),
      northeast: LatLng(norte, este),
    );
  }
}

extension on Coordenada {
  LatLng aLatLng() => LatLng(latitud, longitud);
}
