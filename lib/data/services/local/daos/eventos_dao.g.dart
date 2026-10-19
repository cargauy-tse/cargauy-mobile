// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'eventos_dao.dart';

// ignore_for_file: type=lint
mixin _$EventosDaoMixin on DatabaseAccessor<AppDatabase> {
  $EventosTable get eventos => attachedDatabase.eventos;
  $FotosEventoTable get fotosEvento => attachedDatabase.fotosEvento;
  EventosDaoManager get managers => EventosDaoManager(this);
}

class EventosDaoManager {
  final _$EventosDaoMixin _db;
  EventosDaoManager(this._db);
  $$EventosTableTableManager get eventos =>
      $$EventosTableTableManager(_db.attachedDatabase, _db.eventos);
  $$FotosEventoTableTableManager get fotosEvento =>
      $$FotosEventoTableTableManager(_db.attachedDatabase, _db.fotosEvento);
}
