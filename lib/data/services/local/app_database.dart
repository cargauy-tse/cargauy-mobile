import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// Local SQLite database, the app's source of truth (offline-first).
///
/// Tables live in `tables/` (one file per table) and are registered in
/// [DriftDatabase.tables]; queries live in DAOs under `daos/`.
@DriftDatabase(tables: [], daos: [])
class AppDatabase extends _$AppDatabase {
  /// Pass an [executor] in tests, e.g. `NativeDatabase.memory()`.
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // Add step-by-step migrations here when bumping [schemaVersion].
    },
  );

  static QueryExecutor _openConnection() => driftDatabase(
    name: 'carga_uy',
    native: const DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
  );
}
