import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class GRNItems extends Table with TenantEntity {
  IntColumn get grnId => integer()();
  IntColumn get productId => integer()();
  TextColumn get batchNumber => text()();
  DateTimeColumn get expiryDate => dateTime().nullable()();
  IntColumn get quantityReceived => integer()();
  IntColumn get actualCostPriceKobo => integer()();
  IntColumn get sellingPriceKobo => integer()();
}
