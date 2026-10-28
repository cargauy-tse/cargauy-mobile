import 'package:drift/drift.dart';

import '../../../../domain/models/enums_guia.dart';
import '../app_database.dart';
import '../tables/tabla_guias.dart';
import '../tables/tabla_rutas_guia.dart';

part 'rutas_guia_dao.g.dart';

@DriftAccessor(tables: [RutasGuia, Guias])
class RutasGuiaDao extends DatabaseAccessor<AppDatabase>
    with _$RutasGuiaDaoMixin {
  RutasGuiaDao(super.attachedDatabase);

  /// `null` si todavía no se pidió.
  Stream<FilaRutaGuia?> observarRuta(String guiaId) => (select(
    rutasGuia,
  )..where((r) => r.guiaId.equals(guiaId))).watchSingleOrNull();

  Future<void> guardar(RutasGuiaCompanion fila) =>
      into(rutasGuia).insertOnConflictUpdate(fila);

  /// Guías vigentes locales cuya ruta no está en caché. Las del historial se
  /// piden recién al abrirlas.
  Future<List<String>> idsFaltantes() async {
    final consulta = selectOnly(guias)
      ..addColumns([guias.id])
      ..where(
        guias.estado.isNotInValues(EstadoGuia.historicos) &
            guias.id.isNotInQuery(
              selectOnly(rutasGuia)..addColumns([rutasGuia.guiaId]),
            ),
      );
    final filas = await consulta.get();
    return [for (final f in filas) f.read(guias.id)!];
  }

  /// Borra las rutas de guías que ya no están.
  Future<void> borrarHuerfanos() =>
      (delete(rutasGuia)..where(
            (r) => r.guiaId.isNotInQuery(
              selectOnly(guias)..addColumns([guias.id]),
            ),
          ))
          .go();
}
