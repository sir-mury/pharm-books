import 'package:drift/drift.dart';
import 'package:pharm_books/core/errors/app_failure.dart';
import 'package:pharm_books/core/result.dart';
import 'package:pharm_books/core/shared/logger.dart';
import 'package:sqlite3/sqlite3.dart' show SqliteException;
import 'package:pharm_books/data/database/database.dart';
import 'package:pharm_books/data/database/tables/tenants_table.dart';
import 'package:pharm_books/data/database/tables/tenant_membership.dart';
import 'package:pharm_books/data/database/tables/users_table.dart';

part 'auth_and_tenant_dao.g.dart';

class RegistrationResult {
  final String tenantId;
  final String userId;
  final String membershipId;

  RegistrationResult({
    required this.tenantId,
    required this.userId,
    required this.membershipId,
  });
}

class UserMembershipInfo {
  final String membershipId;
  final String tenantId;
  final String pharmacyName;
  final String pharmacyStatus;
  final String role; // 'OWNER', 'PHARMACIST', 'CASHIER'

  UserMembershipInfo({
    required this.membershipId,
    required this.tenantId,
    required this.pharmacyName,
    required this.pharmacyStatus,
    required this.role,
  });
}

class TenantStaffInfo {
  final String membershipId;
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String role;
  final String status; // 'active' or 'inactive'

  TenantStaffInfo({
    required this.membershipId,
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.role,
    required this.status,
  });
}

@DriftAccessor(tables: [Tenants, Users, TenantMemberships])
class AuthAndTenantDao extends DatabaseAccessor<AppDatabase>
    with _$AuthAndTenantDaoMixin {
  AuthAndTenantDao(super.db);

  Future<Result<RegistrationResult, AppFailure>> createPharmacyAndOwner({
    required String pharmacyName,
    required String businessRegistrationNumber,
    required String email,
    required String phone,
    required String address,
    required String ownerName,
    required String ownerEmail,
    required String ownerPhone,
    required String ownerAddress,
    required String ownerPasswordHash,
  }) async {
    try {
      return await transaction(() async {
        final normalizedOwnerEmail = ownerEmail.trim().toLowerCase();
        final existingUser =
            await (select(users)
                  ..where((tbl) => tbl.email.equals(normalizedOwnerEmail)))
                .getSingleOrNull();
        final normalizedTenantEmail = email.trim().toLowerCase();
        final existingTenant =
            await (select(tenants)
                  ..where((tbl) => tbl.email.equals(normalizedTenantEmail)))
                .getSingleOrNull();

        if (existingUser != null || existingTenant != null) {
          return Result<RegistrationResult, AppFailure>.failure(
            const EmailAlreadyInUseFailure(),
            errorCode: 'EMAIL_ALREADY_IN_USE',
          );
        }

        final String tenantId = generateUuidV7String();
        final String userId = generateUuidV7String();

        await into(tenants).insert(
          TenantsCompanion.insert(
            id: Value(tenantId),
            pharmacyName: pharmacyName,
            businessRegistrationNumber: Value(businessRegistrationNumber),
            email: email,
            phone: phone,
            address: address,
            subscriptionPlan: 'free'.toUpperCase(),
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
            isActive: Value(true), // Active status
            version: 1,
          ),
        );

        await into(users).insert(
          UsersCompanion.insert(
            id: Value(userId),
            tenantId: tenantId,
            name: ownerName,
            email: ownerEmail,
            phone: Value(ownerPhone),
            address: Value(ownerAddress),
            passwordHash: ownerPasswordHash,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
            version: 1,
          ),
        );

        final String membershipId = generateUuidV7String();
        await into(tenantMemberships).insert(
          TenantMembershipsCompanion.insert(
            id: Value(membershipId),
            tenantId: tenantId,
            userId: userId,
            role: 'OWNER',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );

        return Result.success(
          RegistrationResult(
            tenantId: tenantId,
            userId: userId,
            membershipId: membershipId,
          ),
        );
      });
    } on SqliteException catch (error, stackTrace) {
      AppLogger.error(
        'Failed to create pharmacy and owner.',
        error,
        stackTrace,
      );
      return Result<RegistrationResult, AppFailure>.failure(
        const DatabaseFailure(),
        errorCode: 'TENANT_CREATION_FAILED',
      );
    }
  }

  Future<Result<User?, AppFailure>> getSingleUserByEmail(String email) async {
    try {
      return Result.success(await _findUserByEmail(email));
    } on SqliteException catch (error, stackTrace) {
      AppLogger.error('Failed to look up user by email.', error, stackTrace);
      return Result<User?, AppFailure>.failure(
        const DatabaseFailure(),
        errorCode: 'USER_LOOKUP_FAILED',
      );
    }
  }

  Future<User?> _findUserByEmail(String email) {
    final normalizedEmail = email.trim().toLowerCase();
    return (select(users)
          ..where((tbl) => tbl.email.equals(normalizedEmail))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<Result<List<UserMembershipInfo>, AppFailure>> getMembershipsByUserId(
    String userId,
  ) async {
    try {
      final query =
          (select(tenantMemberships).join([
              innerJoin(
                tenants,
                tenants.id.equalsExp(tenantMemberships.tenantId),
              ),
            ])..where(
              (tenantMemberships.userId.equals(userId)) &
                  (tenantMemberships.isActive.equals(true)),
            ))
            ..get();
      final rows = await query.get();
      return Result.success(
        rows.map((row) {
          final membership = row.readTable(tenantMemberships);
          final tenant = row.readTable(tenants);
          return UserMembershipInfo(
            membershipId: membership.id,
            tenantId: tenant.id,
            pharmacyName: tenant.pharmacyName,
            pharmacyStatus: tenant.isActive ? 'active' : 'inactive',
            role: membership.role,
          );
        }).toList(),
      );
    } on SqliteException catch (error, stackTrace) {
      AppLogger.error(
        'Failed to look up memberships for user.',
        error,
        stackTrace,
      );
      return Result<List<UserMembershipInfo>, AppFailure>.failure(
        const DatabaseFailure(),
        errorCode: 'USER_MEMBERSHIPS_LOOKUP_FAILED',
      );
    }
  }

  Future<Result<RegistrationResult, AppFailure>> inviteOrAddStaff({
    required String tenantId,
    required String name,
    required String email,
    String? phone,
    String? address,
    String? passwordHash,
    required String role, // 'PHARMACIST' or 'CASHIER'
  }) async {
    try {
      return await transaction(() async {
        final existingUser = await _findUserByEmail(email);

        String userId;
        if (existingUser != null) {
          userId = existingUser.id;
        } else {
          if (passwordHash == null) {
            return Result<RegistrationResult, AppFailure>.failure(
              const PasswordHashRequiredFailure(),
              errorCode: 'STAFF_PASSWORD_REQUIRED',
            );
          }
          userId = generateUuidV7String();
          await into(users).insert(
            UsersCompanion.insert(
              id: Value(userId),
              tenantId: tenantId,
              name: name,
              email: email,
              phone: phone != null ? Value(phone) : const Value.absent(),
              address: Value(address ?? ''),
              passwordHash: passwordHash,
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
              version: 1,
            ),
          );
        }

        final existingMembership =
            await (select(tenantMemberships)..where(
                  (tbl) =>
                      tbl.tenantId.equals(tenantId) & tbl.userId.equals(userId),
                ))
                .getSingleOrNull();

        String membershipId;
        if (existingMembership != null) {
          membershipId = existingMembership.id;
        } else {
          membershipId = generateUuidV7String();
          await into(tenantMemberships).insert(
            TenantMembershipsCompanion.insert(
              id: Value(membershipId),
              tenantId: tenantId,
              userId: userId,
              role: role.toUpperCase(),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
          );
        }

        return Result<RegistrationResult, AppFailure>.success(
          RegistrationResult(
            tenantId: tenantId,
            userId: userId,
            membershipId: membershipId,
          ),
        );
      });
    } on SqliteException catch (error, stackTrace) {
      AppLogger.error('Failed to invite or add staff.', error, stackTrace);
      return Result<RegistrationResult, AppFailure>.failure(
        const DatabaseFailure(),
        errorCode: 'STAFF_INVITATION_FAILED',
      );
    }
  }

  // Retrieves all staff members for a given tenant. (Active and inactive memberships are included.)
  Future<Result<List<TenantStaffInfo>, AppFailure>> getStaffForTenant(
    String tenantId,
  ) async {
    try {
      final query = (select(tenantMemberships).join([
        innerJoin(users, users.id.equalsExp(tenantMemberships.userId)),
      ])..where((tenantMemberships.tenantId.equals(tenantId))))..get();
      final rows = await query.get();
      final staffList = rows.map((row) {
        final membership = row.readTable(tenantMemberships);
        final user = row.readTable(users);
        return TenantStaffInfo(
          membershipId: membership.id,
          userId: user.id,
          name: user.name,
          email: user.email,
          phone: user.phone ?? '',
          address: user.address ?? "",
          role: membership.role,
          status: membership.isActive ? 'active' : 'inactive',
        );
      }).toList();
      return Result.success(staffList);
    } on SqliteException catch (error, stackTrace) {
      AppLogger.error('Failed to look up staff for tenant.', error, stackTrace);
      return Result.failure(
        const DatabaseFailure(),
        errorCode: 'STAFF_LOOKUP_FAILED',
      );
    }
  }

  Future<Result> updateStaffMemberRole({
    required String membershipId,
    required String newRole,
  }) async {
    try {
      final updatedCount =
          await (update(
            tenantMemberships,
          )..where((tbl) => tbl.id.equals(membershipId))).write(
            TenantMembershipsCompanion(role: Value(newRole.toUpperCase())),
          );
      if (updatedCount == 0) {
        return Result.failure(
          const NotFoundFailure('Staff membership'),
          errorCode: 'STAFF_MEMBERSHIP_NOT_FOUND',
        );
      }
      return Result.success(null);
    } on SqliteException catch (error, stackTrace) {
      AppLogger.error('Failed to update staff member role.', error, stackTrace);
      return Result.failure(
        const DatabaseFailure(),
        errorCode: 'STAFF_ROLE_UPDATE_FAILED',
      );
    }
  }

  Future<Result> updateStaffMemberStatus({
    required String membershipId,
    required bool newStatus,
  }) async {
    try {
      final updatedCount =
          await (update(tenantMemberships)
                ..where((tbl) => tbl.id.equals(membershipId)))
              .write(TenantMembershipsCompanion(isActive: Value(newStatus)));
      if (updatedCount == 0) {
        return Result.failure(
          const NotFoundFailure('Staff membership'),
          errorCode: 'STAFF_MEMBERSHIP_NOT_FOUND',
        );
      }
      return Result.success(null);
    } on SqliteException catch (error, stackTrace) {
      AppLogger.error(
        'Failed to update staff member status.',
        error,
        stackTrace,
      );
      return Result.failure(
        const DatabaseFailure(),
        errorCode: 'STAFF_STATUS_UPDATE_FAILED',
      );
    }
  }
}
