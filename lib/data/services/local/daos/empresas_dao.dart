import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/tabla_empresas.dart';

part 'empresas_dao.g.dart';

@DriftAccessor(tables: [Empresas])
class EmpresasDao extends DatabaseAccessor<AppDatabase>
    with _$EmpresasDaoMixin {
  EmpresasDao(super.attachedDatabase);

  Stream<List<FilaEmpresa>> observarEmpresas() =>
      (select(empresas)..orderBy([(e) => OrderingTerm.asc(e.nombre)])).watch();

  Future<void> reemplazarTodas(List<EmpresasCompanion> filas) =>
      transaction(() async {
        await delete(empresas).go();
        await batch((b) => b.insertAll(empresas, filas));
      });
}
