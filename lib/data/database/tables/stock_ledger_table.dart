import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class StockLedger extends Table with TenantEntity {
  IntColumn get productId => integer()();
  IntColumn get batchId => integer().nullable()();
  TextColumn get movementType => text()();
  IntColumn get quantityChange => integer()();
  TextColumn get referenceType => text()();
  IntColumn get referenceId => integer().nullable()();
  TextColumn get reason => text().nullable()();
  IntColumn get performedBy => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}
