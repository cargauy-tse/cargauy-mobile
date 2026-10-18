import 'package:drift/drift.dart';

/// Vehículos de las guías del chofer (`/vehiculos/{id}`), para mostrarlos sin
/// conexión. Se borran cuando ninguna guía los usa.
@DataClassName('FilaVehiculo')
class Vehiculos extends Table {
  TextColumn get id => text()();
  TextColumn get matricula => text()();
  TextColumn get marca => text()();
  TextColumn get modelo => text()();
  RealColumn get peso => real()();
  RealColumn get capacidad => real()();
  TextColumn get empresaId => text()();

  @override
  Set<Column> get primaryKey => {id};
}
