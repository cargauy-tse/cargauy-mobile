import 'package:drift/drift.dart';

import '../../../../domain/models/enums_guia.dart';

/// Empresas para las que trabaja el chofer (`/empresas/mias`).
@DataClassName('FilaEmpresa')
class Empresas extends Table {
  TextColumn get id => text()();
  TextColumn get nombre => text()();
  TextColumn get numero => text()();
  TextColumn get rubro => textEnum<Rubro>()();

  @override
  Set<Column> get primaryKey => {id};
}
