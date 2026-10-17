import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Par verifier/challenge de un único intento de login con gub.uy.
///
/// El verifier se mantiene solo en memoria y nunca se registra en logs.
typedef ParPkce = ({String verifier, String challenge});

/// Genera un par nuevo: 32 bytes aleatorios seguros como verifier
/// (base64url sin padding) y su SHA-256 como challenge.
ParPkce generarParPkce([Random? random]) {
  final rnd = random ?? Random.secure();
  final bytes = List<int>.generate(32, (_) => rnd.nextInt(256));
  final verifier = _base64UrlSinPadding(bytes);
  return (verifier: verifier, challenge: calcularChallenge(verifier));
}

/// SHA-256 de los bytes ASCII de [verifier], en base64url sin padding.
String calcularChallenge(String verifier) =>
    _base64UrlSinPadding(sha256.convert(ascii.encode(verifier)).bytes);

String _base64UrlSinPadding(List<int> bytes) =>
    base64Url.encode(bytes).replaceAll('=', '');
