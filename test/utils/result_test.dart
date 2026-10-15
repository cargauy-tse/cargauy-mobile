import 'package:carga_uy/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Result.ok exposes its value', () {
    const Result<int> result = Result.ok(1);
    expect(result, isA<Ok<int>>().having((r) => r.value, 'value', 1));
  });

  test('Result.error exposes its exception', () {
    final Result<int> result = Result.error(Exception('boom'));
    expect(result, isA<Error<int>>());
  });
}
