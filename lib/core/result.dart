import 'package:pharm_books/core/errors/app_failure.dart';

sealed class Result<T, E extends AppFailure> {
  const Result();

  factory Result.success(T value) = Success<T, E>;

  factory Result.failure(E failure, {String? errorCode}) = Failure<T, E>;
}

final class Success<T, E extends AppFailure> extends Result<T, E> {
  const Success(this.value);

  final T value;
}

final class Failure<T, E extends AppFailure> extends Result<T, E> {
  const Failure(this.failure, {this.errorCode});

  final E failure;
  final String? errorCode;
}
