// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_and_tenant_dao.dart';

// ignore_for_file: type=lint
mixin _$AuthAndTenantDaoMixin on DatabaseAccessor<AppDatabase> {
  $TenantsTable get tenants => attachedDatabase.tenants;
  $UsersTable get users => attachedDatabase.users;
  $TenantMembershipsTable get tenantMemberships =>
      attachedDatabase.tenantMemberships;
  AuthAndTenantDaoManager get managers => AuthAndTenantDaoManager(this);
}

class AuthAndTenantDaoManager {
  final _$AuthAndTenantDaoMixin _db;
  AuthAndTenantDaoManager(this._db);
  $$TenantsTableTableManager get tenants =>
      $$TenantsTableTableManager(_db.attachedDatabase, _db.tenants);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db.attachedDatabase, _db.users);
  $$TenantMembershipsTableTableManager get tenantMemberships =>
      $$TenantMembershipsTableTableManager(
        _db.attachedDatabase,
        _db.tenantMemberships,
      );
}
