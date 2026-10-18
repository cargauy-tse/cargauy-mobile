// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehiculos_dao.dart';

// ignore_for_file: type=lint
mixin _$VehiculosDaoMixin on DatabaseAccessor<AppDatabase> {
  $VehiculosTable get vehiculos => attachedDatabase.vehiculos;
  $GuiasTable get guias => attachedDatabase.guias;
  VehiculosDaoManager get managers => VehiculosDaoManager(this);
}

class VehiculosDaoManager {
  final _$VehiculosDaoMixin _db;
  VehiculosDaoManager(this._db);
  $$VehiculosTableTableManager get vehiculos =>
      $$VehiculosTableTableManager(_db.attachedDatabase, _db.vehiculos);
  $$GuiasTableTableManager get guias =>
      $$GuiasTableTableManager(_db.attachedDatabase, _db.guias);
}
