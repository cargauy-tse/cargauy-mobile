/// Motivo por el que no se pudieron traer datos del backend. Los datos locales
/// quedan como estaban.
enum TipoErrorSincronizacion {
  /// No se pudo contactar al backend (sin red o timeout).
  sinConexion,

  /// El backend respondió con un error 5xx.
  servidor,

  desconocido,
}

class ErrorSincronizacion implements Exception {
  const ErrorSincronizacion(this.tipo);

  final TipoErrorSincronizacion tipo;

  @override
  String toString() => 'ErrorSincronizacion(${tipo.name})';
}
