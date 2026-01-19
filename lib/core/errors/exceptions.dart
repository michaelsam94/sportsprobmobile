/// Base exception class
abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => message;
}

/// Server exception (API errors)
class ServerException extends AppException {
  final int? statusCode;

  const ServerException(
    super.message, {
    super.code,
    this.statusCode,
  });
}

/// Network exception (no internet, timeout)
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code});
}

/// Cache exception (local storage errors)
class CacheException extends AppException {
  const CacheException(super.message, {super.code});
}

/// Validation exception
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});
}

