import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class Prescriptions extends Table with TenantEntity {
  IntColumn get customerId => integer()();
  TextColumn get prescriberName => text()();
  TextColumn get prescriberRegistrationNumber => text().nullable()();
  DateTimeColumn get prescriptionDate => dateTime()();
  TextColumn get notes => text().nullable()();
  IntColumn get recordedBy => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}
