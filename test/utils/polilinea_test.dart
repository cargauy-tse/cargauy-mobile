import 'package:carga_uy/domain/models/coordenada.dart';
import 'package:carga_uy/utils/polilinea.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('decodifica el ejemplo de Google', () {
    expect(decodificarPolilinea(r'_p~iF~ps|U_ulLnnqC_mqNvxq`@'), const [
      Coordenada(latitud: 38.5, longitud: -120.2),
      Coordenada(latitud: 40.7, longitud: -120.95),
      Coordenada(latitud: 43.252, longitud: -126.453),
    ]);
  });

  test('decodifica coordenadas del hemisferio sur', () {
    expect(decodificarPolilinea('~k_tE~p_vI_dyK~qy@_mpG~lpG'), const [
      Coordenada(latitud: -34.9, longitud: -56.2),
      Coordenada(latitud: -32.8, longitud: -56.5),
      Coordenada(latitud: -31.4, longitud: -57.9),
    ]);
  });

  test('vacía no tiene puntos', () {
    expect(decodificarPolilinea(''), isEmpty);
  });

  test('truncada lanza FormatException', () {
    // Le falta la longitud del único punto.
    expect(() => decodificarPolilinea('_p~iF'), throwsFormatException);
    // Corta en medio de un valor.
    expect(() => decodificarPolilinea('_p~iF~ps'), throwsFormatException);
  });
}
