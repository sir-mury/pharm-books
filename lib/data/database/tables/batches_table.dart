import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class Batches extends Table with TenantEntity {
  IntColumn get productId => integer()();
  TextColumn get batchNumber => text()();
  DateTimeColumn get expiryDate => dateTime()();
  IntColumn get costPriceKobo => integer()();
  IntColumn get sellingPriceKobo => integer()();
  IntColumn get quantityReceived => integer()();
  IntColumn get quantityAvailable => integer()();
  IntColumn get supplierId => integer().nullable()();
  DateTimeColumn get receivedAt => dateTime().nullable()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get deletedAt => boolean().nullable()();
  IntColumn get version => integer()();
}
