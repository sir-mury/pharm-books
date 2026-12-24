sealed class AppFailure {
  const AppFailure();

  String get message;
}

sealed class AuthFailure extends AppFailure {
  const AuthFailure();
}

final class InvalidCredentialsFailure extends AuthFailure {
  const InvalidCredentialsFailure();

  @override
  String get message => 'Email or password is incorrect.';
}

final class EmailAlreadyInUseFailure extends AuthFailure {
  const EmailAlreadyInUseFailure();

  @override
  String get message => 'This email address is already in use.';
}

final class PasswordHashRequiredFailure extends AuthFailure {
  const PasswordHashRequiredFailure();

  @override
  String get message => 'A password is required to create this account.';
}

final class UnauthenticatedFailure extends AuthFailure {
  const UnauthenticatedFailure();

  @override
  String get message => 'You must sign in to continue.';
}

final class ValidationFailure extends AppFailure {
  const ValidationFailure(this.message);

  @override
  final String message;
}

final class NotFoundFailure extends AppFailure {
  const NotFoundFailure(this.resource);

  final String resource;

  @override
  String get message => '$resource was not found.';
}

final class PermissionDeniedFailure extends AppFailure {
  const PermissionDeniedFailure();

  @override
  String get message => 'You do not have permission to perform this action.';
}

final class DatabaseFailure extends AppFailure {
  const DatabaseFailure();

  @override
  String get message => 'A local data operation failed.';
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure();

  @override
  String get message => 'The network request could not be completed.';
}

final class SyncFailure extends AppFailure {
  const SyncFailure();

  @override
  String get message => 'Data could not be synchronized.';
}

final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure();

  @override
  String get message => 'An unexpected error occurred.';
}
