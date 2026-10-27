// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rutas_guia_dao.dart';

// ignore_for_file: type=lint
mixin _$RutasGuiaDaoMixin on DatabaseAccessor<AppDatabase> {
  $RutasGuiaTable get rutasGuia => attachedDatabase.rutasGuia;
  $GuiasTable get guias => attachedDatabase.guias;
  RutasGuiaDaoManager get managers => RutasGuiaDaoManager(this);
}

class RutasGuiaDaoManager {
  final _$RutasGuiaDaoMixin _db;
  RutasGuiaDaoManager(this._db);
  $$RutasGuiaTableTableManager get rutasGuia =>
      $$RutasGuiaTableTableManager(_db.attachedDatabase, _db.rutasGuia);
  $$GuiasTableTableManager get guias =>
      $$GuiasTableTableManager(_db.attachedDatabase, _db.guias);
}
