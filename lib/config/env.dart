import 'package:flutter/foundation.dart';

/// Build-time configuration, set with `--dart-define=KEY=value`.
abstract final class Env {
  static const _apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// Si no se define `API_BASE_URL`, apunta al backend local. En el emulador
  /// de Android `localhost` es el propio emulador; el host es `10.0.2.2`.
  static String get apiBaseUrl {
    if (_apiBaseUrl.isNotEmpty) return _apiBaseUrl;
    final isAndroid =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    final host = isAndroid ? '10.0.2.2' : 'localhost';
    return 'http://$host:8080/api';
  }
}
