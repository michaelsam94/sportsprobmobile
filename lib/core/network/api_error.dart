import 'package:dio/dio.dart';

/// API error model
class ApiError {
  final String message;
  final int? statusCode;
  final String? errorCode;
  final Map<String, dynamic>? errors;
  final ApiErrorType type;

  const ApiError({
    required this.message,
    this.statusCode,
    this.errorCode,
    this.errors,
    required this.type,
  });

  /// Create from DioException
  factory ApiError.fromDioException(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return ApiError(
            message: 'Connection timeout. Please check your internet connection.',
            type: ApiErrorType.timeout,
          );

        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          final data = error.response?.data;

          String message = 'Server error occurred';
          Map<String, dynamic>? errors;
          String? errorCode;

          if (data is Map<String, dynamic>) {
            message = data['message'] ?? 
                     data['detail'] ?? 
                     data['error'] ?? 
                     message;
            errors = data['errors'] as Map<String, dynamic>?;
            errorCode = data['code']?.toString();
          } else if (data is String) {
            message = data;
          }

          return ApiError(
            message: message,
            statusCode: statusCode,
            errorCode: errorCode,
            errors: errors,
            type: _getErrorTypeFromStatusCode(statusCode),
          );

        case DioExceptionType.cancel:
          return ApiError(
            message: 'Request was cancelled',
            type: ApiErrorType.cancelled,
          );

        case DioExceptionType.connectionError:
          return ApiError(
            message: 'No internet connection. Please check your network.',
            type: ApiErrorType.network,
          );

        case DioExceptionType.badCertificate:
          return ApiError(
            message: 'SSL certificate error',
            type: ApiErrorType.ssl,
          );

      case DioExceptionType.unknown:
        return ApiError(
          message: error.message ?? 'An unexpected error occurred',
          type: ApiErrorType.unknown,
        );
      }
    }

    return ApiError(
      message: error.toString(),
      type: ApiErrorType.unknown,
    );
  }

  /// Get error type from HTTP status code
  static ApiErrorType _getErrorTypeFromStatusCode(int? statusCode) {
    if (statusCode == null) return ApiErrorType.unknown;

    if (statusCode >= 400 && statusCode < 500) {
      if (statusCode == 401) return ApiErrorType.unauthorized;
      if (statusCode == 403) return ApiErrorType.forbidden;
      if (statusCode == 404) return ApiErrorType.notFound;
      return ApiErrorType.client;
    }

    if (statusCode >= 500) {
      return ApiErrorType.server;
    }

    return ApiErrorType.unknown;
  }

  @override
  String toString() {
    return 'ApiError(message: $message, statusCode: $statusCode, type: $type)';
  }
}

/// API error types
enum ApiErrorType {
  network,
  timeout,
  server,
  client,
  unauthorized,
  forbidden,
  notFound,
  cancelled,
  ssl,
  unknown,
}

