// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guias_dao.dart';

// ignore_for_file: type=lint
mixin _$GuiasDaoMixin on DatabaseAccessor<AppDatabase> {
  $GuiasTable get guias => attachedDatabase.guias;
  $EmpresasTable get empresas => attachedDatabase.empresas;
  $SincronizacionesTable get sincronizaciones =>
      attachedDatabase.sincronizaciones;
  $EventosTable get eventos => attachedDatabase.eventos;
  GuiasDaoManager get managers => GuiasDaoManager(this);
}

class GuiasDaoManager {
  final _$GuiasDaoMixin _db;
  GuiasDaoManager(this._db);
  $$GuiasTableTableManager get guias =>
      $$GuiasTableTableManager(_db.attachedDatabase, _db.guias);
  $$EmpresasTableTableManager get empresas =>
      $$EmpresasTableTableManager(_db.attachedDatabase, _db.empresas);
  $$SincronizacionesTableTableManager get sincronizaciones =>
      $$SincronizacionesTableTableManager(
        _db.attachedDatabase,
        _db.sincronizaciones,
      );
  $$EventosTableTableManager get eventos =>
      $$EventosTableTableManager(_db.attachedDatabase, _db.eventos);
}
