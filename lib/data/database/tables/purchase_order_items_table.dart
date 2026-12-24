import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class PurchaseOrderItems extends Table with TenantEntity {
  IntColumn get purchaseOrderId => integer()();
  IntColumn get productId => integer()();
  IntColumn get quantityOrdered => integer()();
  IntColumn get expectedCostKobo => integer()();
  IntColumn get expectedSellingPriceKobo => integer()();
}
