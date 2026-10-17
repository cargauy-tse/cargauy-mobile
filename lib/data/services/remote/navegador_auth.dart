import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'navegador_auth.g.dart';

@Riverpod(keepAlive: true)
NavegadorAuth navegadorAuth(Ref ref) => const NavegadorAuth();

/// Abre una sesión de autenticación del sistema (Custom Tabs en Android,
/// ASWebAuthenticationSession en iOS). Nunca un WebView embebido.
class NavegadorAuth {
  const NavegadorAuth();

  /// Abre [url] y espera la redirección a [esquemaRetorno]`://`.
  ///
  /// Devuelve `null` si el usuario cerró el navegador.
  Future<Uri?> autenticar(Uri url, {required String esquemaRetorno}) async {
    try {
      final resultado = await FlutterWebAuth2.authenticate(
        url: url.toString(),
        callbackUrlScheme: esquemaRetorno,
        // Sesión no efímera: reutiliza la sesión de gub.uy del navegador.
        options: const FlutterWebAuth2Options(preferEphemeral: false),
      );
      return Uri.parse(resultado);
    } on PlatformException catch (e) {
      if (e.code == 'CANCELED') return null;
      rethrow;
    }
  }
}
