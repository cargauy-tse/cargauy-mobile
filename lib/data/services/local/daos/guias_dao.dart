import 'package:drift/drift.dart';

import '../../../../domain/models/enums_guia.dart';
import '../app_database.dart';
import '../tables/tabla_empresas.dart';
import '../tables/tabla_guias.dart';
import '../tables/tabla_sincronizaciones.dart';

part 'guias_dao.g.dart';

/// Guía con el nombre de su empresa; `null` si la empresa no está en caché
/// (el chofer ya no trabaja para ella).
typedef FilaGuiaConEmpresa = ({FilaGuia guia, String? empresaNombre});

@DriftAccessor(tables: [Guias, Empresas, Sincronizaciones])
class GuiasDao extends DatabaseAccessor<AppDatabase> with _$GuiasDaoMixin {
  GuiasDao(super.attachedDatabase);

  static const _recurso = 'guias';

  /// Primero las que están en curso; después por fecha.
  Stream<List<FilaGuiaConEmpresa>> observarGuias({String? empresaId}) {
    final consulta = _guiasConEmpresa();
    if (empresaId != null) consulta.where(guias.empresaId.equals(empresaId));
    consulta.orderBy([
      OrderingTerm.desc(guias.estado.equalsValue(EstadoGuia.enCurso)),
      OrderingTerm.asc(guias.fecha),
      OrderingTerm.asc(guias.id),
    ]);
    return consulta.watch().map(
      (filas) => [for (final fila in filas) _leer(fila)],
    );
  }

  /// `null` si la guía no está (o se borró en un refresco).
  Stream<FilaGuiaConEmpresa?> observarGuia(String id) =>
      (_guiasConEmpresa()..where(guias.id.equals(id))).watchSingleOrNull().map(
        (fila) => fila == null ? null : _leer(fila),
      );

  JoinedSelectStatement<HasResultSet, dynamic> _guiasConEmpresa() => select(
    guias,
  ).join([leftOuterJoin(empresas, empresas.id.equalsExp(guias.empresaId))]);

  FilaGuiaConEmpresa _leer(TypedResult fila) => (
    guia: fila.readTable(guias),
    empresaNombre: fila.readTableOrNull(empresas)?.nombre,
  );

  /// Cantidad de guías por id de empresa, sin importar el filtro activo.
  Stream<Map<String, int>> observarCantidadPorEmpresa() {
    final cantidad = guias.id.count();
    final consulta = selectOnly(guias)
      ..addColumns([guias.empresaId, cantidad])
      ..groupBy([guias.empresaId]);
    return consulta.watch().map(
      (filas) => {
        for (final fila in filas)
          fila.read(guias.empresaId)!: fila.read(cantidad)!,
      },
    );
  }

  /// Reemplaza las guías locales por [filas], que deben ser **todas** las
  /// guías vigentes del servidor: las que no están se borran (se desasignaron
  /// o dejaron de estar vigentes). Las de [conservar] quedan como estaban.
  Future<void> reconciliar(
    List<GuiasCompanion> filas, {
    Set<String> conservar = const {},
    required DateTime ahora,
  }) => transaction(() async {
    await batch((b) => b.insertAllOnConflictUpdate(guias, filas));
    final ids = {for (final f in filas) f.id.value, ...conservar};
    // TODO(sincronizacion): no borrar guías con eventos pendientes o fallidos.
    await (delete(guias)..where((g) => g.id.isNotIn(ids))).go();
    await into(sincronizaciones).insertOnConflictUpdate(
      SincronizacionesCompanion.insert(recurso: _recurso, ultimaEn: ahora),
    );
  });

  Stream<DateTime?> observarUltimaSincronizacion() =>
      (select(sincronizaciones)..where((s) => s.recurso.equals(_recurso)))
          .watchSingleOrNull()
          .map((fila) => fila?.ultimaEn);
}
