import 'package:dio/dio.dart';
import '../../../config/env/env_config.dart';

/// Logging interceptor for API requests and responses
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (EnvConfig.instance.enableLogging) {
      print('┌─────────────────────────────────────────────────────────');
      print('│ REQUEST');
      print('├─────────────────────────────────────────────────────────');
      print('│ ${options.method} ${options.uri}');
      if (options.queryParameters.isNotEmpty) {
        print('│ Query Parameters: ${options.queryParameters}');
      }
      if (options.headers.isNotEmpty) {
        print('│ Headers: ${options.headers}');
      }
      if (options.data != null) {
        print('│ Body: ${options.data}');
      }
      print('└─────────────────────────────────────────────────────────');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (EnvConfig.instance.enableLogging) {
      print('┌─────────────────────────────────────────────────────────');
      print('│ RESPONSE');
      print('├─────────────────────────────────────────────────────────');
      print('│ ${response.requestOptions.method} ${response.requestOptions.uri}');
      print('│ Status Code: ${response.statusCode}');
      print('│ Status Message: ${response.statusMessage}');
      if (response.data != null) {
        final dataStr = response.data.toString();
        final truncated = dataStr.length > 500 
            ? '${dataStr.substring(0, 500)}...' 
            : dataStr;
        print('│ Data: $truncated');
      }
      print('└─────────────────────────────────────────────────────────');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (EnvConfig.instance.enableLogging) {
      print('┌─────────────────────────────────────────────────────────');
      print('│ ERROR');
      print('├─────────────────────────────────────────────────────────');
      print('│ ${err.requestOptions.method} ${err.requestOptions.uri}');
      print('│ Error Type: ${err.type}');
      print('│ Status Code: ${err.response?.statusCode}');
      print('│ Message: ${err.message}');
      if (err.response?.data != null) {
        print('│ Response Data: ${err.response?.data}');
      }
      print('└─────────────────────────────────────────────────────────');
    }
    super.onError(err, handler);
  }
}

