import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'traza.dart';

/// Logs estructurados: cada log es una línea JSON por la salida estándar
/// (consola de `flutter run`, logcat en Android) con el nombre del logger,
/// el nivel y, si corre dentro de una operación ([Traza.ejecutar]), su
/// `traceId`/`spanId`, que es el mismo que usa el backend.
class Logger {
  const Logger(this.name);

  final String name;

  void info(String message) => _log('INFO', message);

  void warning(String message, [Object? error, StackTrace? stackTrace]) =>
      _log('WARNING', message, error, stackTrace);

  void severe(String message, [Object? error, StackTrace? stackTrace]) =>
      _log('SEVERE', message, error, stackTrace);

  void _log(
    String level,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    final traza = Traza.actual;
    debugPrint(
      jsonEncode({
        'timestamp': DateTime.now().toUtc().toIso8601String(),
        'level': level,
        'servicio': 'cargauy-mobile',
        'logger': name,
        'message': message,
        'traceId': ?traza?.traceId,
        'spanId': ?traza?.spanId,
        'error': ?error?.toString(),
        'stackTrace': ?stackTrace?.toString(),
      }),
    );
  }
}
