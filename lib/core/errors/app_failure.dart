sealed class AppFailure {
  const AppFailure();
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure();
}

final class NotFoundFailure extends AppFailure {
  const NotFoundFailure();
}

final class InvalidDataFailure extends AppFailure {
  const InvalidDataFailure();
}

final class ConfigurationFailure extends AppFailure {
  const ConfigurationFailure();
}

final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure();
}

sealed class AppResult<T> {
  const AppResult();
}

final class AppSuccess<T> extends AppResult<T> {
  const AppSuccess(this.value);

  final T value;
}

final class AppError<T> extends AppResult<T> {
  const AppError(this.failure);

  final AppFailure failure;
}
