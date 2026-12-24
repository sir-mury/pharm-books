import 'package:drift/drift.dart';
import 'package:uuid/v7monotonic.dart';

String generateUuidV7String() {
  final generator = UuidV7Monotonic();
  return generator.generate();
}

class Tenants extends Table {
  TextColumn get id => text().clientDefault(() => generateUuidV7String())();
  TextColumn get pharmacyName => text()();
  TextColumn get businessRegistrationNumber => text().nullable()();
  TextColumn get email => text()();
  TextColumn get phone => text()();
  TextColumn get address => text()();
  TextColumn get logoUrl => text().nullable()();
  TextColumn get subscriptionPlan => text()();
  BoolColumn get isActive => boolean().withDefault(
    const Constant(true),
  )(); // true for active, false for inactive
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get deletedAt => boolean().nullable()();
  IntColumn get version => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
