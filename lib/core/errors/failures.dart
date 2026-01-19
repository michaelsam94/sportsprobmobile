/// Base class for all failures in the application
abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() => message;
}

/// Server failure (API errors)
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// Network failure (no internet, timeout, etc.)
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code});
}

/// Cache failure (local storage errors)
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// Validation failure (input validation errors)
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}

/// Unknown failure
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, {super.code});
}

