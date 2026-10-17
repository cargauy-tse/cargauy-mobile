import 'package:carga_uy/utils/pkce.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('el challenge coincide con el vector de RFC 7636', () {
    expect(
      calcularChallenge('dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk'),
      'E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM',
    );
  });

  test('genera verifier y challenge de 43 caracteres base64url', () {
    final par = generarParPkce();
    final base64Url = RegExp(r'^[A-Za-z0-9_-]{43}$');

    expect(par.verifier, matches(base64Url));
    expect(par.challenge, matches(base64Url));
    expect(par.challenge, calcularChallenge(par.verifier));
  });

  test('cada llamada genera un par distinto', () {
    expect(generarParPkce().verifier, isNot(generarParPkce().verifier));
  });
}
