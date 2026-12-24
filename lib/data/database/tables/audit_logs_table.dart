import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class AuditLogs extends Table with TenantEntity {
  TextColumn get action => text()();
  TextColumn get entityType => text()();
  IntColumn get entityId => integer()();
  TextColumn get previousValues => text().nullable()();
  TextColumn get newValues => text().nullable()();
  TextColumn get deviceId => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}
