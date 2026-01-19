import 'package:dio/dio.dart';
import '../../../core/network/api_error.dart';
import '../../../core/network/api_response.dart';
import '../../../core/network/interceptors/auth_interceptor.dart';
import '../../../core/network/interceptors/error_interceptor.dart';
import '../../../core/network/interceptors/logging_interceptor.dart';
import '../../../core/network/interceptors/retry_interceptor.dart';
import '../../../config/env/env_config.dart';

/// Base API client using Dio
/// Handles all HTTP requests with interceptors for logging, error handling, and retry
class ApiClient {
  late final Dio _dio;
  late final AuthInterceptor _authInterceptor;

  ApiClient({
    Dio? dio,
    String? baseUrl,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
    bool? enableLogging,
    bool? enableRetry,
    int? maxRetries,
  }) {
    final config = EnvConfig.instance;

    _dio = dio ??
        Dio(
          BaseOptions(
            baseUrl: baseUrl ?? config.baseUrl,
            connectTimeout: connectTimeout ?? const Duration(seconds: 30),
            receiveTimeout: receiveTimeout ?? const Duration(seconds: 30),
            sendTimeout: sendTimeout ?? const Duration(seconds: 30),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            validateStatus: (status) {
              // Consider status codes < 500 as success for error handling
              return status! < 500;
            },
          ),
        );

    // Initialize auth interceptor
    _authInterceptor = AuthInterceptor();

    // Add interceptors in order (order matters!)
    _dio.interceptors.add(_authInterceptor);

    if (enableRetry ?? true) {
      _dio.interceptors.add(
        RetryInterceptor(
          dio: _dio,
          maxRetries: maxRetries ?? 3,
        ),
      );
    }

    _dio.interceptors.add(ErrorInterceptor());

    if (enableLogging ?? config.enableLogging) {
      _dio.interceptors.add(LoggingInterceptor());
    }
  }

  /// Set API key for authentication
  void setApiKey(String? apiKey) {
    _authInterceptor.setApiKey(apiKey);
  }

  /// Set authentication token
  void setAuthToken(String? token) {
    _authInterceptor.setAuthToken(token);
  }

  /// Clear authentication
  void clearAuth() {
    _authInterceptor.clearAuth();
  }

  /// GET request
  /// 
  /// Example:
  /// ```dart
  /// final response = await apiClient.get<List<Player>>(
  ///   '/api/v1/players',
  ///   queryParameters: {'team_id': '123'},
  /// );
  /// ```
  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );

      return _handleResponse<T>(response, parser: parser);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: ${e.toString()}',
        statusCode: 0,
      );
    }
  }

  /// POST request
  Future<ApiResponse<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      return _handleResponse<T>(response, parser: parser);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: ${e.toString()}',
        statusCode: 0,
      );
    }
  }

  /// PUT request
  Future<ApiResponse<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      return _handleResponse<T>(response, parser: parser);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: ${e.toString()}',
        statusCode: 0,
      );
    }
  }

  /// PATCH request
  Future<ApiResponse<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      return _handleResponse<T>(response, parser: parser);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: ${e.toString()}',
        statusCode: 0,
      );
    }
  }

  /// DELETE request
  Future<ApiResponse<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      return _handleResponse<T>(response, parser: parser);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: ${e.toString()}',
        statusCode: 0,
      );
    }
  }

  /// Handle successful response
  ApiResponse<T> _handleResponse<T>(
    Response response, {
    T Function(dynamic)? parser,
  }) {
    final statusCode = response.statusCode ?? 200;

    // Check if status code indicates success
    if (statusCode >= 200 && statusCode < 300) {
      final data = response.data;

      // If parser is provided, use it to parse the data
      if (parser != null && data != null) {
        try {
          final parsedData = parser(data);
          return ApiResponse.success(parsedData, statusCode: statusCode);
        } catch (e) {
          return ApiResponse.error(
            'Failed to parse response: ${e.toString()}',
            statusCode: statusCode,
          );
        }
      }

      // Normalize response structure
      if (data is Map<String, dynamic>) {
        // Check for common response formats
        if (data.containsKey('data')) {
          // Format: { "data": [...], "message": "..." }
          final responseData = data['data'];
          final message = data['message'] as String?;

          if (parser != null && responseData != null) {
            try {
              final parsedData = parser(responseData);
              return ApiResponse.success(parsedData, statusCode: statusCode);
            } catch (e) {
              return ApiResponse.error(
                message ?? 'Failed to parse response',
                statusCode: statusCode,
              );
            }
          }

          if (responseData != null) {
            return ApiResponse.success(
              responseData as T,
              statusCode: statusCode,
            );
          } else {
            return ApiResponse.error(
              message ?? 'No data in response',
              statusCode: statusCode,
            );
          }
        } else if (data.containsKey('results')) {
          // Format: { "results": [...], "count": 10 }
          final results = data['results'];
          if (results != null) {
            return ApiResponse.success(
              results as T,
              statusCode: statusCode,
            );
          } else {
            return ApiResponse.error(
              'No results in response',
              statusCode: statusCode,
            );
          }
        }
      }

      // Return data as-is if no specific format detected
      if (data != null) {
        return ApiResponse.success(
          data as T,
          statusCode: statusCode,
        );
      } else {
        return ApiResponse.error(
          'No data in response',
          statusCode: statusCode,
        );
      }
    } else {
      // Status code indicates error
      final message = _extractErrorMessage(response.data);
      return ApiResponse.error(
        message,
        statusCode: statusCode,
      );
    }
  }

  /// Handle error response
  ApiResponse<T> _handleError<T>(DioException error) {
    final apiError = error.error is ApiError
        ? error.error as ApiError
        : ApiError.fromDioException(error);

    return ApiResponse.error(
      apiError.message,
      statusCode: apiError.statusCode,
      errors: apiError.errors,
    );
  }

  /// Extract error message from response data
  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] ??
          data['detail'] ??
          data['error'] ??
          'An error occurred';
    } else if (data is String) {
      return data;
    }
    return 'An error occurred';
  }

  /// Cancel all pending requests
  void cancelRequests({CancelToken? cancelToken}) {
    if (cancelToken != null) {
      cancelToken.cancel('Request cancelled');
    } else {
      _dio.close(force: true);
    }
  }
}
