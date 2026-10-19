/// No se pudo guardar un evento en el dispositivo (base local o fotos).
class ErrorRegistroEvento implements Exception {
  const ErrorRegistroEvento();

  @override
  String toString() => 'ErrorRegistroEvento()';
}
