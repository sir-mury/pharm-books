import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharm_books/core/errors/app_failure.dart';
import 'package:pharm_books/core/result.dart';
import 'package:pharm_books/data/database/daos/auth_and_tenant_dao.dart';
import 'package:pharm_books/data/database/database.dart';

void main() {
  late AppDatabase database;
  late AuthAndTenantDao dao;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    dao = database.authAndTenantDao;
  });

  tearDown(() async {
    await database.close();
  });

  group('AuthAndTenantDao Result handling', () {
    test('user lookup succeeds with null when no user matches', () async {
      final result = await dao.getSingleUserByEmail('missing@example.com');

      expect(result, isA<Success<User?, AppFailure>>());
      expect((result as Success<User?, AppFailure>).value, isNull);
    });

    test(
      'membership lookup succeeds with an empty list when none exist',
      () async {
        final result = await dao.getMembershipsByUserId('missing-user');

        expect(result, isA<Success<List<UserMembershipInfo>, AppFailure>>());
        expect(
          (result as Success<List<UserMembershipInfo>, AppFailure>).value,
          isEmpty,
        );
      },
    );

    test(
      'staff invitation returns a failure when a new user has no password hash',
      () async {
        final result = await dao.inviteOrAddStaff(
          tenantId: 'tenant-id',
          name: 'New Staff',
          email: 'staff@example.com',
          role: 'CASHIER',
        );

        expect(result, isA<Failure<RegistrationResult, AppFailure>>());
        final failure = result as Failure<RegistrationResult, AppFailure>;
        expect(failure.failure, isA<PasswordHashRequiredFailure>());
        expect(failure.errorCode, 'STAFF_PASSWORD_REQUIRED');
      },
    );
  });
}
