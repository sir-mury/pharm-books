import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class Sales extends Table with TenantEntity {
  TextColumn get receiptNumber => text()();
  IntColumn get customerId => integer().nullable()();
  IntColumn get subtotalKobo => integer()(); // Store in smallest currency unit
  IntColumn get discountKobo => integer()(); // Store in smallest currency unit
  IntColumn get taxKobo => integer()(); // Store in smallest currency unit
  IntColumn get totalKobo => integer()(); // Store in smallest currency unit
  IntColumn get amountPaidKobo =>
      integer().nullable()(); // Store in smallest currency unit
  IntColumn get balanceKobo =>
      integer().nullable()(); // Store in smallest currency unit
  TextColumn get paymentStatus => text()(); // PAID, UNPAID, PARTIAL
  TextColumn get saleStatus => text()(); // COMPLETED, CANCELLED, REFUNDED
  IntColumn get cashierId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}
