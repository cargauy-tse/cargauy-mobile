import 'package:carga_uy/utils/formato_distancia.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('redondea a un decimal con coma', () {
    expect(formatearDistancia(512.347), '512,3 km');
    expect(formatearDistancia(0.96), '1 km');
  });

  test('separa los miles con punto', () {
    expect(formatearDistancia(1234.56), '1.234,6 km');
  });

  test('sin decimales de más', () {
    expect(formatearDistancia(80), '80 km');
    expect(formatearDistancia(79.98), '80 km');
  });
}
