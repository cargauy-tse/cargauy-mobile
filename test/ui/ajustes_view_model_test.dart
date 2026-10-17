import 'package:carga_uy/ui/ajustes/view_models/ajustes_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatearCi', () {
    test('agrupa los miles y separa el dígito verificador', () {
      expect(formatearCi('12345678'), '1.234.567-8');
      expect(formatearCi('1234567'), '123.456-7');
    });

    test('deja intacto lo que no son solo dígitos', () {
      expect(formatearCi('1.234.567-8'), '1.234.567-8');
      expect(formatearCi(''), '');
    });
  });

  test('formatearRol pasa a oración', () {
    expect(formatearRol('CHOFER'), 'Chofer');
    expect(formatearRol('ADMIN_EMPRESA'), 'Admin empresa');
  });
}
