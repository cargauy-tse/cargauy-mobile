import 'package:drift/drift.dart';

import '../../../../domain/models/enums_evento.dart';
import '../app_database.dart';
import '../tables/tabla_eventos.dart';
import '../tables/tabla_fotos_evento.dart';

part 'eventos_dao.g.dart';

/// Evento con la cantidad de fotos guardadas en el dispositivo (las que
/// esperan para enviarse con él).
typedef FilaEventoConFotos = ({FilaEvento evento, int fotosLocales});

@DriftAccessor(tables: [Eventos, FotosEvento])
class EventosDao extends DatabaseAccessor<AppDatabase> with _$EventosDaoMixin {
  EventosDao(super.attachedDatabase);

  /// En orden cronológico, como los devuelve el backend.
  Stream<List<FilaEventoConFotos>> observarEventos(String guiaId) {
    final fotos = subqueryExpression<int>(
      selectOnly(fotosEvento)
        ..addColumns([fotosEvento.posicion.count()])
        ..where(fotosEvento.eventoId.equalsExp(eventos.id)),
    );
    final consulta = select(eventos).addColumns([fotos])
      ..where(eventos.guiaId.equals(guiaId))
      ..orderBy([
        OrderingTerm.asc(eventos.timestamp),
        OrderingTerm.asc(eventos.orden),
      ]);
    return consulta.watch().map(
      (filas) => [
        for (final fila in filas)
          (evento: fila.readTable(eventos), fotosLocales: fila.read(fotos)!),
      ],
    );
  }

  /// Agrega [evento] al final de la cola con sus [rutasFotos] (relativas),
  /// en ese orden. Ignora el `orden` que traiga [evento].
  Future<void> insertar(EventosCompanion evento, List<String> rutasFotos) =>
      transaction(() async {
        final maximo = eventos.orden.max();
        final ultimo = await (selectOnly(
          eventos,
        )..addColumns([maximo])).map((f) => f.read(maximo)).getSingle();
        await into(eventos)
            .insert(evento.copyWith(orden: Value((ultimo ?? 0) + 1)));
        await batch(
          (b) => b.insertAll(fotosEvento, [
            for (final (i, ruta) in rutasFotos.indexed)
              FotosEventoCompanion.insert(
                eventoId: evento.id.value,
                posicion: i,
                ruta: ruta,
              ),
          ]),
        );
      });

  /// Guías con eventos por enviar, la del pendiente más antiguo primero.
  Future<List<String>> guiasConPendientes() {
    final primero = eventos.orden.min();
    final consulta = selectOnly(eventos)
      ..addColumns([eventos.guiaId, primero])
      ..where(eventos.estadoEnvio.equalsValue(EstadoEnvioEvento.pendiente))
      ..groupBy([eventos.guiaId])
      ..orderBy([OrderingTerm.asc(primero)]);
    return consulta.map((f) => f.read(eventos.guiaId)!).get();
  }

  /// El próximo evento a enviar de [guiaId], con sus fotos en orden.
  Future<({FilaEvento evento, List<String> fotos})?> siguientePendiente(
    String guiaId,
  ) async {
    final evento =
        await (select(eventos)
              ..where(
                (e) =>
                    e.guiaId.equals(guiaId) &
                    e.estadoEnvio.equalsValue(EstadoEnvioEvento.pendiente),
              )
              ..orderBy([(e) => OrderingTerm.asc(e.orden)])
              ..limit(1))
            .getSingleOrNull();
    if (evento == null) return null;
    return (evento: evento, fotos: await _rutasDe([evento.id]));
  }

  /// Saca el evento de la cola. Devuelve las rutas de sus fotos, que ya no
  /// hacen falta.
  Future<List<String>> marcarEnviado(String id) =>
      _sacarDeLaCola(id, EstadoEnvioEvento.enviado);

  Future<List<String>> marcarRechazado(String id, String? codigo) =>
      _sacarDeLaCola(id, EstadoEnvioEvento.rechazado, codigo: codigo);

  Future<List<String>> _sacarDeLaCola(
    String id,
    EstadoEnvioEvento estado, {
    String? codigo,
  }) => transaction(() async {
    final rutas = await _rutasDe([id]);
    await (delete(fotosEvento)..where((f) => f.eventoId.equals(id))).go();
    await (update(eventos)..where((e) => e.id.equals(id))).write(
      EventosCompanion(
        estadoEnvio: Value(estado),
        codigoRechazo: Value(codigo),
        cantidadFotos: Value(rutas.length),
      ),
    );
    return rutas;
  });

  Future<void> incrementarIntentos(String id) => customUpdate(
    'UPDATE eventos SET intentos = intentos + 1 WHERE id = ?',
    variables: [Variable.withString(id)],
    updates: {eventos},
  );

  /// Borra un evento rechazado (el chofer ya vio el error).
  Future<void> descartarRechazado(String id) =>
      (delete(eventos)..where(
            (e) =>
                e.id.equals(id) &
                e.estadoEnvio.equalsValue(EstadoEnvioEvento.rechazado),
          ))
          .go();

  /// Reemplaza los eventos enviados de [guiaId] por [filas], la lista
  /// completa del backend. Los pendientes y rechazados quedan, salvo los que
  /// ya están en [filas]: el envío llegó aunque la app no se enteró. Devuelve
  /// las rutas de las fotos que dejaron de hacer falta.
  Future<List<String>> reemplazarEnviados(
    String guiaId,
    List<EventosCompanion> filas,
  ) => transaction(() async {
    final ids = [for (final f in filas) f.id.value];
    final rutas = await _rutasDe(ids);
    await (delete(fotosEvento)..where((f) => f.eventoId.isIn(ids))).go();
    await (delete(eventos)..where(
          (e) =>
              e.guiaId.equals(guiaId) &
              e.estadoEnvio.equalsValue(EstadoEnvioEvento.enviado),
        ))
        .go();
    await batch((b) => b.insertAllOnConflictUpdate(eventos, filas));
    return rutas;
  });

  /// Eventos pendientes o rechazados: los que se pierden al cerrar sesión.
  Future<int> contarNoEnviados() {
    final cantidad = eventos.id.count();
    return (selectOnly(eventos)
          ..addColumns([cantidad])
          ..where(
            eventos.estadoEnvio.equalsValue(EstadoEnvioEvento.enviado).not(),
          ))
        .map((f) => f.read(cantidad)!)
        .getSingle();
  }

  /// Todas las rutas de fotos que siguen en uso.
  Future<Set<String>> rutasEnUso() =>
      select(fotosEvento).map((f) => f.ruta).get().then((r) => r.toSet());

  Future<List<String>> _rutasDe(List<String> eventoIds) =>
      (select(fotosEvento)
            ..where((f) => f.eventoId.isIn(eventoIds))
            ..orderBy([(f) => OrderingTerm.asc(f.posicion)]))
          .map((f) => f.ruta)
          .get();
}
