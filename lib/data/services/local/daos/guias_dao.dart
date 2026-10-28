import 'package:drift/drift.dart';

import '../../../../domain/models/enums_evento.dart';
import '../../../../domain/models/enums_guia.dart';
import '../app_database.dart';
import '../tables/tabla_empresas.dart';
import '../tables/tabla_eventos.dart';
import '../tables/tabla_guias.dart';
import '../tables/tabla_sincronizaciones.dart';

part 'guias_dao.g.dart';

/// Guía con el nombre de su empresa (`null` si la empresa no está en caché:
/// el chofer ya no trabaja para ella) y si tiene un inicio o un fin que el
/// backend no rechazó, aunque todavía no se haya enviado.
typedef FilaGuiaConEmpresa = ({
  FilaGuia guia,
  String? empresaNombre,
  bool conInicio,
  bool conFin,
});

@DriftAccessor(tables: [Guias, Empresas, Sincronizaciones, Eventos])
class GuiasDao extends DatabaseAccessor<AppDatabase> with _$GuiasDaoMixin {
  GuiasDao(super.attachedDatabase);

  static const _recurso = 'guias';

  // Las mismas instancias al agregarlas a la consulta y al leerlas.
  late final _conInicio = _conEvento(TipoEvento.inicio);
  late final _conFin = _conEvento(TipoEvento.fin);

  /// Las vigentes o, si [historicas], las finalizadas y no realizadas, según
  /// el estado efectivo (ver [_historica]). Las vigentes van primero las que
  /// están en curso (también si el inicio no se envió) y después por fecha;
  /// las históricas, de la más nueva a la más vieja.
  Stream<List<FilaGuiaConEmpresa>> observarGuias({
    String? empresaId,
    bool historicas = false,
  }) {
    final consulta = _guiasConEmpresa();
    var filtro = historicas ? _historica : _historica.not();
    if (empresaId != null) filtro &= guias.empresaId.equals(empresaId);
    consulta.where(filtro);
    if (historicas) {
      consulta.orderBy([
        OrderingTerm.desc(guias.fecha),
        OrderingTerm.asc(guias.id),
      ]);
    } else {
      final enCurso =
          (guias.estado.equalsValue(EstadoGuia.enCurso) | _conInicio) &
          _conFin.not();
      consulta.orderBy([
        OrderingTerm.desc(enCurso),
        OrderingTerm.asc(guias.fecha),
        OrderingTerm.asc(guias.id),
      ]);
    }
    return consulta.watch().map(
      (filas) => [for (final fila in filas) _leer(fila)],
    );
  }

  /// `null` si la guía no está (o se borró en un refresco).
  Stream<FilaGuiaConEmpresa?> observarGuia(String id) =>
      (_guiasConEmpresa()..where(guias.id.equals(id))).watchSingleOrNull().map(
        (fila) => fila == null ? null : _leer(fila),
      );

  JoinedSelectStatement<HasResultSet, dynamic> _guiasConEmpresa() =>
      select(guias).join([
        leftOuterJoin(empresas, empresas.id.equalsExp(guias.empresaId)),
      ])..addColumns([_conInicio, _conFin]);

  FilaGuiaConEmpresa _leer(TypedResult fila) => (
    guia: fila.readTable(guias),
    empresaNombre: fila.readTableOrNull(empresas)?.nombre,
    conInicio: fila.read(_conInicio)!,
    conFin: fila.read(_conFin)!,
  );

  /// Si el viaje ya terminó o no se hizo, contando los eventos sin enviar:
  /// un fin local la finaliza y un inicio local saca a una no realizada.
  /// Debe dar lo mismo que `estadoEfectivo` en el repositorio.
  Expression<bool> get _historica =>
      _conFin |
      guias.estado.equalsValue(EstadoGuia.finalizada) |
      (guias.estado.equalsValue(EstadoGuia.noRealizada) & _conInicio.not());

  /// Si la guía tiene un evento [tipo] no rechazado.
  Expression<bool> _conEvento(TipoEvento tipo) => existsQuery(
    select(eventos)..where(
      (e) =>
          e.guiaId.equalsExp(guias.id) &
          e.tipo.equalsValue(tipo) &
          e.estadoEnvio.equalsValue(EstadoEnvioEvento.rechazado).not(),
    ),
  );

  /// Cantidad de guías vigentes (o [historicas]) por id de empresa, sin
  /// importar el filtro activo.
  Stream<Map<String, int>> observarCantidadPorEmpresa({
    bool historicas = false,
  }) {
    final cantidad = guias.id.count();
    final consulta = selectOnly(guias)
      ..addColumns([guias.empresaId, cantidad])
      ..where(historicas ? _historica : _historica.not())
      ..groupBy([guias.empresaId]);
    return consulta.watch().map(
      (filas) => {
        for (final fila in filas)
          fila.read(guias.empresaId)!: fila.read(cantidad)!,
      },
    );
  }

  /// Reemplaza las guías locales por [filas], que deben ser **todas** las
  /// guías vigentes del servidor más las finalizadas y no realizadas desde el
  /// día [desde] (`YYYY-MM-DD`): las que no están se borran (se desasignaron).
  /// Las finalizadas y no realizadas de antes de [desde] ya no se sincronizan
  /// y quedan como historial. También quedan como estaban las de [conservar]
  /// y las que tienen eventos pendientes o rechazados, para seguir
  /// mostrándolos.
  Future<void> reconciliar(
    List<GuiasCompanion> filas, {
    Set<String> conservar = const {},
    required String desde,
    required DateTime ahora,
  }) => transaction(() async {
    await batch((b) => b.insertAllOnConflictUpdate(guias, filas));
    final ids = {for (final f in filas) f.id.value, ...conservar};
    await (delete(guias)..where(
          (g) =>
              g.id.isNotIn(ids) &
              (g.estado.isInValues(EstadoGuia.historicos) &
                      g.fecha.isSmallerThanValue(desde))
                  .not() &
              notExistsQuery(
                select(eventos)..where(
                  (e) =>
                      e.guiaId.equalsExp(g.id) &
                      e.estadoEnvio
                          .equalsValue(EstadoEnvioEvento.enviado)
                          .not(),
                ),
              ),
        ))
        .go();
    await into(sincronizaciones).insertOnConflictUpdate(
      SincronizacionesCompanion.insert(recurso: _recurso, ultimaEn: ahora),
    );
  });

  Stream<DateTime?> observarUltimaSincronizacion() =>
      (select(sincronizaciones)..where((s) => s.recurso.equals(_recurso)))
          .watchSingleOrNull()
          .map((fila) => fila?.ultimaEn);
}
