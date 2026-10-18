import 'package:carga_uy/utils/formato_peso.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formatearPeso', () {
    expect(formatearPeso(15000.5), '15.000,5 kg');
    expect(formatearPeso(1200), '1.200 kg');
    expect(formatearPeso(0.125), '0,125 kg');
  });
}
