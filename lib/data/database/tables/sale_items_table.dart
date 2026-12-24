import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class SaleItems extends Table with TenantEntity {
  IntColumn get saleId => integer()();
  IntColumn get productId => integer()();
  IntColumn get batchId => integer().nullable()();
  IntColumn get quantity => integer()();
  IntColumn get unitPriceKobo => integer()(); // Store in smallest currency unit
  IntColumn get unitCostSnapshotKobo =>
      integer()(); // Store in smallest currency unit
  IntColumn get discountKobo => integer()(); // Store in smallest currency unit
  IntColumn get subtotalKobo => integer()(); // Store in smallest currency unit
}
