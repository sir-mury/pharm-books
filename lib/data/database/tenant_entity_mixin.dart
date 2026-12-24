import 'package:drift/drift.dart';
import 'package:pharm_books/consts/uuid_generator.dart';

mixin TenantEntity on Table {
  TextColumn get id => text().clientDefault(() => generateUuidV7String())();
  TextColumn get tenantId => text()();

  @override
  Set<Column> get primaryKey => {id};
}
