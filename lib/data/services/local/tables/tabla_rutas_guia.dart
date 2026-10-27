import 'package:drift/drift.dart';

/// Ruta esperada de cada guía local (`/guias/{id}/ruta`), para verla sin
/// conexión. Una fila con los campos en `null` indica que el backend no tiene
/// ruta para esa guía; sin fila, todavía no se pidió. Se borran cuando la guía
/// deja de estar.
@DataClassName('FilaRutaGuia')
class RutasGuia extends Table {
  TextColumn get guiaId => text()();

  /// *Encoded Polyline* de Google, tal como llega: se decodifica al leerla.
  TextColumn get polilinea => text().nullable()();
  RealColumn get distanciaKm => real().nullable()();
  IntColumn get duracionSegundos => integer().nullable()();

  @override
  Set<Column> get primaryKey => {guiaId};
}
