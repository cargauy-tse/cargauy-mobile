import 'package:freezed_annotation/freezed_annotation.dart';

import 'coordenada.dart';

part 'ruta_guia.freezed.dart';

/// Ruta en auto que calculó el backend para una guía. Es la misma para todos:
/// la app no la recalcula.
@freezed
abstract class RutaGuia with _$RutaGuia {
  const factory RutaGuia({
    /// De cerca del origen a cerca del destino (a lo sumo ~1 km, porque el
    /// trazado se ajusta a la calle).
    required List<Coordenada> puntos,
    required double distanciaKm,

    /// Estimada al crear o modificar la guía.
    required Duration duracion,
  }) = _RutaGuia;
}

/// La ruta de una guía según la caché local.
@freezed
sealed class EstadoRuta with _$EstadoRuta {
  /// Todavía no se pidió (o se pidió sin conexión).
  const factory EstadoRuta.noCacheada() = RutaNoCacheada;

  /// El backend no tiene ruta para la guía (guías anteriores a la
  /// funcionalidad).
  const factory EstadoRuta.sinRuta() = SinRuta;
  const factory EstadoRuta.disponible(RutaGuia ruta) = RutaDisponible;
}
