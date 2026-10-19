import 'package:drift/drift.dart';

/// Fotos de un incidente que todavía no se envió. Se borran (fila y archivo)
/// cuando el evento sale de la cola.
@DataClassName('FilaFotoEvento')
class FotosEvento extends Table {
  TextColumn get eventoId => text()();

  /// Orden en que se suben, desde 0.
  IntColumn get posicion => integer()();

  /// Relativa al directorio de soporte de la app: en iOS la ruta absoluta
  /// del contenedor cambia entre actualizaciones.
  TextColumn get ruta => text()();

  @override
  Set<Column> get primaryKey => {eventoId, posicion};
}
