import 'package:carga_uy/utils/formato_fecha.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formatearFecha', () {
    final ahora = DateTime(2026, 10, 17, 23, 30);
    expect(formatearFecha(DateTime(2026, 10, 17), ahora), 'Hoy');
    expect(formatearFecha(DateTime(2026, 10, 18), ahora), 'Mañana');
    expect(formatearFecha(DateTime(2026, 10, 16), ahora), 'Ayer');
    expect(formatearFecha(DateTime(2026, 11, 5), ahora), '05/11/2026');
  });

  test('formatearHace', () {
    final ahora = DateTime(2026, 10, 17, 12);
    String hace(Duration d) => formatearHace(ahora.subtract(d), ahora);
    expect(hace(const Duration(seconds: 20)), 'hace instantes');
    expect(hace(const Duration(minutes: 5)), 'hace 5 min');
    expect(hace(const Duration(hours: 3)), 'hace 3 h');
    expect(hace(const Duration(days: 1)), 'hace 1 día');
    expect(hace(const Duration(days: 4)), 'hace 4 días');
  });

  test('formatearDia', () {
    expect(formatearDia(DateTime(2026, 3, 5)), '2026-03-05');
    expect(formatearDia(DateTime(2026, 10, 17, 23, 59)), '2026-10-17');
  });
}
