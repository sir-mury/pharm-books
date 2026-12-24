import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class Devices extends Table with TenantEntity {
  TextColumn get deviceId => text()();
  TextColumn get deviceName => text().nullable()();
  TextColumn get platform => text()(); // web, windows, macos, ios, android
  TextColumn get appVersion => text().nullable()();
  DateTimeColumn get lastSeen => dateTime()();
}
