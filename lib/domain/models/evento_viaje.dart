import 'package:freezed_annotation/freezed_annotation.dart';

import 'coordenada.dart';
import 'enums_evento.dart';

part 'evento_viaje.freezed.dart';

/// Evento del viaje de una guía: registrado en este dispositivo (quizás
/// todavía sin enviar) o traído del backend.
@freezed
abstract class EventoViaje with _$EventoViaje {
  const factory EventoViaje({
    required String id,
    required String guiaId,
    required TipoEvento tipo,

    /// Según el reloj del dispositivo que lo registró.
    required DateTime timestamp,

    /// En kg; solo en carga y descarga.
    double? peso,

    /// Solo en incidentes.
    String? descripcion,
    @Default(0) int cantidadFotos,

    /// Solo en el fin: `true` si lo cerró el sistema.
    bool? autogenerado,

    /// Dónde ocurrió, según el dispositivo; `null` si no la tenía.
    Coordenada? ubicacion,
    required EstadoEnvioEvento estadoEnvio,

    /// Solo si [estadoEnvio] es [EstadoEnvioEvento.rechazado].
    TipoRechazoEvento? rechazo,
  }) = _EventoViaje;
}
