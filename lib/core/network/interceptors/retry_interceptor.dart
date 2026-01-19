import 'package:dio/dio.dart';

/// Retry interceptor for automatic retry on network failures
class RetryInterceptor extends Interceptor {
  final int maxRetries;
  final Duration retryDelay;
  final List<int> retryableStatusCodes;
  final Dio dio;

  RetryInterceptor({
    required this.dio,
    this.maxRetries = 3,
    this.retryDelay = const Duration(seconds: 1),
    this.retryableStatusCodes = const [408, 429, 500, 502, 503, 504],
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Check if request should be retried
    if (!_shouldRetry(err)) {
      return super.onError(err, handler);
    }

    final options = err.requestOptions;
    final retryCount = (options.extra['retryCount'] as int?) ?? 0;

    if (retryCount >= maxRetries) {
      return super.onError(err, handler);
    }

    // Increment retry count
    options.extra['retryCount'] = retryCount + 1;

    // Calculate exponential backoff delay
    final delay = Duration(
      milliseconds: retryDelay.inMilliseconds * (retryCount + 1),
    );

    await Future.delayed(delay);

    try {
      // Retry the request using the same Dio instance
      final response = await dio.fetch(options);
      return handler.resolve(response);
    } catch (e) {
      // If retry fails, continue with error
      return super.onError(err, handler);
    }
  }

  /// Check if error should trigger a retry
  bool _shouldRetry(DioException error) {
    // Retry on network errors
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.connectionError) {
      return true;
    }

    // Retry on specific status codes
    if (error.response != null) {
      final statusCode = error.response!.statusCode;
      return retryableStatusCodes.contains(statusCode);
    }

    return false;
  }
}
