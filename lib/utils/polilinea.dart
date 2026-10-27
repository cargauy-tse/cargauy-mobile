import '../domain/models/coordenada.dart';

/// Decodifica una *Encoded Polyline* de Google con precisión 5 (1e5).
/// Ver https://developers.google.com/maps/documentation/utilities/polylinealgorithm.
///
/// Lanza [FormatException] si el texto está truncado.
List<Coordenada> decodificarPolilinea(String polilinea) {
  final puntos = <Coordenada>[];
  var indice = 0;
  var latitud = 0;
  var longitud = 0;

  // Cada valor es una diferencia con el anterior, en bloques de 5 bits
  // (más 63 para que sean ASCII imprimible) con el bit 0x20 de "sigue".
  int siguienteValor() {
    var resultado = 0;
    var desplazamiento = 0;
    int bloque;
    do {
      if (indice >= polilinea.length) {
        throw FormatException('Polilínea truncada', polilinea, indice);
      }
      bloque = polilinea.codeUnitAt(indice++) - 63;
      resultado |= (bloque & 0x1f) << desplazamiento;
      desplazamiento += 5;
    } while (bloque >= 0x20);
    // El bit menos significativo es el signo.
    return (resultado & 1) != 0 ? ~(resultado >> 1) : resultado >> 1;
  }

  while (indice < polilinea.length) {
    latitud += siguienteValor();
    longitud += siguienteValor();
    puntos.add(Coordenada(latitud: latitud / 1e5, longitud: longitud / 1e5));
  }
  return puntos;
}
