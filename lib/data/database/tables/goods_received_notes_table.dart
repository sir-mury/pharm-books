import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class GoodsReceivedNotes extends Table with TenantEntity {
  IntColumn get purchaseOrderId => integer().nullable()();
  IntColumn get supplierId => integer()();
  TextColumn get receivedBy => text().nullable()();
  DateTimeColumn get receivedAt => dateTime()();
  TextColumn get referenceNumber => text().nullable()();
  TextColumn get notes => text().nullable()();
}
