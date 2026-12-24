import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class PrescriptionItems extends Table with TenantEntity {
  IntColumn get prescriptionId => integer()();
  IntColumn get productId => integer()();
  IntColumn get prescribedQuantity => integer()();
  TextColumn get dosageInstructions => text().nullable()();
  TextColumn get frequency => text().nullable()();
  TextColumn get duration => text().nullable()();
  TextColumn get notes => text().nullable()();
}
