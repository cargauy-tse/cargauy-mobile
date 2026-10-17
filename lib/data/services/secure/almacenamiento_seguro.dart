import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'models/sesion_guardada.dart';

part 'almacenamiento_seguro.g.dart';

@Riverpod(keepAlive: true)
AlmacenamientoSeguro almacenamientoSeguro(Ref ref) => AlmacenamientoSeguro();

/// Acceso al Keychain (iOS) / Keystore (Android). Es el único lugar donde se
/// persiste el token; nunca va a preferencias ni a la base local.
class AlmacenamientoSeguro {
  AlmacenamientoSeguro([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  static const _claveSesion = 'sesion';

  final FlutterSecureStorage _storage;

  /// Devuelve `null` si no hay sesión o si lo guardado no se puede leer.
  Future<SesionGuardada?> leerSesion() async {
    final valor = await _storage.read(key: _claveSesion);
    if (valor == null) return null;
    try {
      return SesionGuardada.fromJson(jsonDecode(valor) as Map<String, dynamic>);
    } on Object {
      await borrarSesion();
      return null;
    }
  }

  Future<void> guardarSesion(SesionGuardada sesion) =>
      _storage.write(key: _claveSesion, value: jsonEncode(sesion.toJson()));

  Future<void> borrarSesion() => _storage.delete(key: _claveSesion);
}
