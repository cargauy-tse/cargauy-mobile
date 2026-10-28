import 'package:drift/drift.dart';

import '../../../../domain/models/enums_guia.dart';
import '../app_database.dart';
import '../tables/tabla_guias.dart';
import '../tables/tabla_vehiculos.dart';

part 'vehiculos_dao.g.dart';

@DriftAccessor(tables: [Vehiculos, Guias])
class VehiculosDao extends DatabaseAccessor<AppDatabase>
    with _$VehiculosDaoMixin {
  VehiculosDao(super.attachedDatabase);

  Stream<FilaVehiculo?> observarVehiculo(String id) =>
      (select(vehiculos)..where((v) => v.id.equals(id))).watchSingleOrNull();

  Future<void> guardar(VehiculosCompanion fila) =>
      into(vehiculos).insertOnConflictUpdate(fila);

  /// Vehículos de alguna guía vigente local que no están en caché. Los del
  /// historial se piden recién al abrir la guía.
  Future<List<String>> idsFaltantes() async {
    final consulta = selectOnly(guias, distinct: true)
      ..addColumns([guias.vehiculoId])
      ..where(
        guias.vehiculoId.isNotNull() &
            guias.estado.isNotInValues(EstadoGuia.historicos) &
            guias.vehiculoId.isNotInQuery(
              selectOnly(vehiculos)..addColumns([vehiculos.id]),
            ),
      );
    final filas = await consulta.get();
    return [for (final f in filas) f.read(guias.vehiculoId)!];
  }

  /// Borra los vehículos que ya no usa ninguna guía local.
  Future<void> borrarHuerfanos() =>
      (delete(vehiculos)..where(
            (v) => v.id.isNotInQuery(
              selectOnly(guias)
                ..addColumns([guias.vehiculoId])
                ..where(guias.vehiculoId.isNotNull()),
            ),
          ))
          .go();
}
