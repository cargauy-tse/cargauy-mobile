// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empresas_dao.dart';

// ignore_for_file: type=lint
mixin _$EmpresasDaoMixin on DatabaseAccessor<AppDatabase> {
  $EmpresasTable get empresas => attachedDatabase.empresas;
  EmpresasDaoManager get managers => EmpresasDaoManager(this);
}

class EmpresasDaoManager {
  final _$EmpresasDaoMixin _db;
  EmpresasDaoManager(this._db);
  $$EmpresasTableTableManager get empresas =>
      $$EmpresasTableTableManager(_db.attachedDatabase, _db.empresas);
}
