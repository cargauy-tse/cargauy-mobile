import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

/// In-memory [AppDatabase] for tests. Override `appDatabaseProvider` with it.
///
/// Streams close synchronously: by default drift closes them with a
/// zero-duration Timer, which widget tests report as pending after the tree
/// is disposed (and then closing the database waits for it forever).
AppDatabase createTestDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(
    DatabaseConnection(
      NativeDatabase.memory(),
      closeStreamsSynchronously: true,
    ),
  );
}
