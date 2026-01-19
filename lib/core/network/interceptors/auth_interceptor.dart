import 'package:dio/dio.dart';
import '../../../config/env/env_config.dart';

/// Authentication interceptor for adding API keys and tokens
class AuthInterceptor extends Interceptor {
  String? _apiKey;
  String? _authToken;

  /// Set API key
  void setApiKey(String? apiKey) {
    _apiKey = apiKey;
  }

  /// Set authentication token
  void setAuthToken(String? token) {
    _authToken = token;
  }

  /// Clear authentication
  void clearAuth() {
    _apiKey = null;
    _authToken = null;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add API key from instance first, then fallback to environment config
    final apiKey = _apiKey ?? EnvConfig.instance.apiKey;
    
    // Debug logging (remove in production)
    if (apiKey == null || apiKey.isEmpty) {
      print('⚠️ AuthInterceptor: No API key found! _apiKey: $_apiKey, EnvConfig.apiKey: ${EnvConfig.instance.apiKey}');
    } else {
      print('✅ AuthInterceptor: Using API key: ${apiKey.substring(0, 10)}...');
    }
    
    if (apiKey != null && apiKey.isNotEmpty) {
      // Set Authorization header with ApiKey scheme
      options.headers['Authorization'] = 'ApiKey $apiKey';
      // Also set X-API-Key header as fallback
      options.headers['X-API-Key'] = apiKey;
    }

    // Add auth token if available (takes precedence)
    if (_authToken != null && _authToken!.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $_authToken';
    }

    super.onRequest(options, handler);
  }
}

