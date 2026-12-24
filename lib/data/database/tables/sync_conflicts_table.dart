import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class SyncConflicts extends Table with TenantEntity {
  IntColumn get localVersion => integer()();
  IntColumn get remoteVersion => integer()();
  TextColumn get conflictType => text()();
  TextColumn get resolutionStatus => text()();
}
