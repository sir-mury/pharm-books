import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class PurchaseOrders extends Table with TenantEntity {
  IntColumn get supplierId => integer()();
  TextColumn get orderNumber => text()();
  IntColumn get status =>
      integer()(); // DRAFT, SUBMITTED, PARTIALLY_RECEIVED, RECEIVED, CANCELLED
  DateTimeColumn get expectedDeliveryDate => dateTime()();
  IntColumn get subtotal => integer()();
  IntColumn get discount => integer()();
  IntColumn get total => integer()();
  IntColumn get createdBy => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
