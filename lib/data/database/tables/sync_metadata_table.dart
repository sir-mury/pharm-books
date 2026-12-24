import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class SyncMetadata extends Table with TenantEntity {
  TextColumn get lastPullCursor => text().nullable()();
  DateTimeColumn get lastSuccessfulSync => dateTime().nullable()();
  TextColumn get deviceId => text().nullable()();
  TextColumn get syncStatus => text()();
}
