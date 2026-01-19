import 'package:dio/dio.dart';
import '../api_error.dart';

/// Error handling interceptor
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Convert DioException to ApiError
    final apiError = ApiError.fromDioException(err);

    // You can add custom error handling logic here
    // For example, show toast notifications, log to crashlytics, etc.

    // Create a new DioException with ApiError in the error field
    final newError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: apiError,
      message: apiError.message,
    );

    super.onError(newError, handler);
  }
}

