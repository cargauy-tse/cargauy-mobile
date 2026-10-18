import 'package:drift/drift.dart';

/// Último refresco exitoso de cada recurso, para mostrar "actualizado hace X"
/// también después de reiniciar la app.
@DataClassName('FilaSincronizacion')
class Sincronizaciones extends Table {
  TextColumn get recurso => text()();
  DateTimeColumn get ultimaEn => dateTime()();

  @override
  Set<Column> get primaryKey => {recurso};
}
