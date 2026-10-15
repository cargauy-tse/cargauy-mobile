import 'package:carga_uy/data/services/local/app_database.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

/// In-memory [AppDatabase] for tests. Override `appDatabaseProvider` with it.
AppDatabase createTestDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(NativeDatabase.memory());
}
