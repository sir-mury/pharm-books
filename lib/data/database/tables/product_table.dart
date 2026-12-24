import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class Products extends Table with TenantEntity {
  TextColumn get name => text()();
  TextColumn get genericName => text()();
  TextColumn get brandName => text()();
  TextColumn get strength => text()();
  TextColumn get dosageForm => text()();
  IntColumn get categoryId => integer()();
  TextColumn get barcode => text()();
  TextColumn get manufacturer => text().nullable()();
  TextColumn get description => text().nullable()();
  IntColumn get reorderLevel => integer()();
  TextColumn get unitOfMeasure => text()();
  TextColumn get packSize => text()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get deletedAt => boolean().nullable()();
  IntColumn get version => integer()();
  IntColumn get createdBy => integer()();
  IntColumn get updatedBy => integer()();
}
