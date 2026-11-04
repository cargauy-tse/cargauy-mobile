import 'package:carga_uy/utils/traza.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('genera ids en el formato de W3C Trace Context', () {
    final traza = Traza.nueva();

    expect(traza.traceId, matches(RegExp(r'^[0-9a-f]{32}$')));
    expect(traza.spanId, matches(RegExp(r'^[0-9a-f]{16}$')));
    expect(traza.traceparent, '00-${traza.traceId}-${traza.spanId}-01');
  });

  test('cada operación tiene su propio traceId', () {
    expect(Traza.nueva().traceId, isNot(Traza.nueva().traceId));
  });

  test('la traza activa sigue después de un await', () async {
    final traza = Traza.nueva();

    final vista = await traza.ejecutar(() async {
      await Future<void>.delayed(Duration.zero);
      return Traza.actual;
    });

    expect(vista, same(traza));
  });

  test('fuera de una operación no hay traza activa', () {
    expect(Traza.actual, isNull);
  });
}
