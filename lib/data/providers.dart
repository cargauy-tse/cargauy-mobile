import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'services/local/app_database.dart';
import 'services/remote/api_client.dart';

part 'providers.g.dart';

/// Single [AppDatabase] instance for the whole app.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient();

// Repository providers go here, e.g.:
//
// @Riverpod(keepAlive: true)
// ShipmentRepository shipmentRepository(Ref ref) => ShipmentRepositoryImpl(
//   dao: ref.watch(appDatabaseProvider).shipmentDao,
//   api: ref.watch(apiClientProvider),
// );
