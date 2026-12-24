import 'package:drift/drift.dart';
import 'package:pharm_books/data/database/tenant_entity_mixin.dart';

class TenantMemberships extends Table with TenantEntity {
  TextColumn get userId => text()();
  TextColumn get role => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  static const Map<String, Set<String>> rolePermissions = {
    'OWNER': {
      'sales.create',
      'sales.refund',
      'inventory.adjust',
      'users.manage',
    },
    'PHARMACIST': {'sales.create', 'inventory.adjust'},
    'CASHIER': {'sales.create'},
  };

  bool canUser(String role, String permission) {
    return rolePermissions[role]?.contains(permission) ?? false;
  }
}
