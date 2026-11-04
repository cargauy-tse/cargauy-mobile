import 'dart:async';
import 'dart:math';

/// Identificador de correlación de una operación, en el formato de W3C Trace
/// Context. Viaja al backend en el header `traceparent`
/// (`00-<traceId>-<spanId>-01`) y cada log lo lleva como `traceId`/`spanId`
/// (ver [Logger]): el backend usa el mismo `traceId` en sus logs y en lo que
/// la operación dispare (Kafka, nodos periféricos), así que se puede seguir de
/// punta a punta.
///
/// La traza activa se guarda en la [Zone]: lo que corre dentro de
/// [Traza.ejecutar], incluidos los `await`, la ve en [Traza.actual].
class Traza {
  Traza._(this.traceId, this.spanId);

  /// Una operación nueva.
  factory Traza.nueva() => Traza._(_aleatorio(16), _aleatorio(8));

  final String traceId;
  final String spanId;

  static const cabecera = 'traceparent';
  static const _claveZona = #traza;
  static final _random = Random.secure();

  /// La traza de la operación en curso, o null si no hay ninguna.
  static Traza? get actual => Zone.current[_claveZona] as Traza?;

  /// El valor del header `traceparent` para esta traza.
  String get traceparent => '00-$traceId-$spanId-01';

  /// Corre [fn] con esta traza activa.
  R ejecutar<R>(R Function() fn) =>
      runZoned(fn, zoneValues: {_claveZona: this});

  static String _aleatorio(int bytes) {
    String valor;
    do {
      valor = List.generate(
        bytes,
        (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ).join();
      // W3C no admite ids en cero
    } while (!valor.contains(RegExp('[^0]')));
    return valor;
  }
}
