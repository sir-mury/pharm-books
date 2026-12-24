import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class Categories extends Table with TenantEntity {
  TextColumn get name => text()();
  TextColumn get description => text()();
  IntColumn get parentCategoryId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
