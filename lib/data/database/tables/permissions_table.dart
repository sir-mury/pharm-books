import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class Permissions extends Table with TenantEntity {
  TextColumn get name => text()();
  TextColumn get description => text()();
  IntColumn get createdBy => integer()();
  DateTimeColumn get createdAt => dateTime()();
}
