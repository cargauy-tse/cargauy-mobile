import 'dart:developer' as developer;

/// Thin wrapper over `dart:developer` logging, scoped by [name].
class Logger {
  const Logger(this.name);

  final String name;

  void info(String message) => developer.log(message, name: name, level: 800);

  void warning(String message, [Object? error, StackTrace? stackTrace]) =>
      developer.log(
        message,
        name: name,
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );

  void severe(String message, [Object? error, StackTrace? stackTrace]) =>
      developer.log(
        message,
        name: name,
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
}
