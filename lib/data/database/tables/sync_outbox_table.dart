import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class SyncOutbox extends Table with TenantEntity {
  TextColumn get operationId => text()();
  TextColumn get entityType => text()();
  IntColumn get entityId => integer()();
  TextColumn get operationType => text()();
  TextColumn get payload => text().nullable()();
  IntColumn get retryCount => integer()();
  TextColumn get status => text()();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastAttemptedAt => dateTime().nullable()();
}
