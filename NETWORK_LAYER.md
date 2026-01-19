# Network Layer Documentation

## Overview

Complete network layer implementation using Dio with interceptors for logging, error handling, retry logic, and response normalization.

## Components Created

### 1. ApiClient (`lib/data/datasources/remote/api_client.dart`)

Main HTTP client class with:
- **Base configuration**: Timeouts, headers, base URL
- **Response normalization**: Handles different API response formats
- **Type-safe requests**: Generic methods with parsers
- **Error handling**: Converts DioException to ApiError
- **Authentication**: Dynamic API key/token management

**Features:**
- GET, POST, PUT, PATCH, DELETE methods
- Custom parser functions for type-safe responses
- Automatic response format detection
- Request cancellation support

### 2. ApiResponse (`lib/core/network/api_response.dart`)

Normalized response wrapper:
- `success`: Boolean indicating success/failure
- `data`: Typed response data
- `message`: Error or success message
- `errors`: Validation errors (if any)
- `statusCode`: HTTP status code

### 3. ApiError (`lib/core/network/api_error.dart`)

Comprehensive error model:
- **Error types**: network, timeout, server, client, unauthorized, etc.
- **Status codes**: HTTP status code tracking
- **Error codes**: Custom error codes from API
- **Error details**: Additional error information

### 4. Interceptors

#### LoggingInterceptor (`lib/core/network/interceptors/logging_interceptor.dart`)
- Logs all requests and responses
- Environment-aware (only in dev mode)
- Detailed request/response information
- Formatted console output

#### RetryInterceptor (`lib/core/network/interceptors/retry_interceptor.dart`)
- Automatic retry on network failures
- Exponential backoff delay
- Configurable max retries (default: 3)
- Retries on specific status codes: 408, 429, 500, 502, 503, 504
- Retries on timeout errors

#### AuthInterceptor (`lib/core/network/interceptors/auth_interceptor.dart`)
- Adds API keys to requests
- Supports `Authorization: ApiKey <key>` header
- Supports `X-API-Key` header
- Dynamic token management
- Environment-based API key injection

#### ErrorInterceptor (`lib/core/network/interceptors/error_interceptor.dart`)
- Converts DioException to ApiError
- Consistent error handling
- Centralized error processing

## Usage Examples

### Basic GET Request

```dart
final apiClient = ApiClient();

final response = await apiClient.get<List<PlayerModel>>(
  '/api/v1/players',
  queryParameters: {'team_id': '123'},
  parser: (data) {
    // Handle different response formats
    List<dynamic> playersList;
    
    if (data is List) {
      playersList = data;
    } else if (data is Map && data.containsKey('data')) {
      playersList = data['data'] as List<dynamic>;
    } else {
      throw Exception('Unexpected format');
    }
    
    return playersList
        .map((json) => PlayerModel.fromJson(json))
        .toList();
  },
);

if (response.isSuccess && response.data != null) {
  final players = response.data!;
  // Use players
} else {
  print('Error: ${response.message}');
}
```

### Setting Authentication

```dart
// Set API key
apiClient.setApiKey('your-api-key-here');

// Or set auth token
apiClient.setAuthToken('your-token-here');

// Clear authentication
apiClient.clearAuth();
```

### Error Handling

```dart
final response = await apiClient.get('/api/v1/players');

if (response.isError) {
  print('Status Code: ${response.statusCode}');
  print('Message: ${response.message}');
  
  if (response.errors != null) {
    // Handle validation errors
    response.errors!.forEach((key, value) {
      print('$key: $value');
    });
  }
}
```

## Response Format Support

The ApiClient automatically normalizes these response formats:

1. **Standard format**: `{ "data": [...], "message": "..." }`
2. **Results format**: `{ "results": [...], "count": 10 }`
3. **Direct array**: `[...]`
4. **Direct object**: `{ ... }`

## Configuration

### Timeouts
- **Connect timeout**: 30 seconds (default)
- **Receive timeout**: 30 seconds (default)
- **Send timeout**: 30 seconds (default)

### Retry Settings
- **Max retries**: 3 (default)
- **Retry delay**: 1 second with exponential backoff
- **Retryable status codes**: 408, 429, 500, 502, 503, 504

### Custom Configuration

```dart
final apiClient = ApiClient(
  baseUrl: 'https://api.example.com',
  connectTimeout: Duration(seconds: 60),
  receiveTimeout: Duration(seconds: 60),
  enableLogging: true,
  enableRetry: true,
  maxRetries: 5,
);
```

## Error Types

The ApiError model categorizes errors:

- `network`: No internet connection
- `timeout`: Request timeout
- `server`: 5xx server errors
- `client`: 4xx client errors
- `unauthorized`: 401 Unauthorized
- `forbidden`: 403 Forbidden
- `notFound`: 404 Not Found
- `cancelled`: Request cancelled
- `ssl`: SSL certificate error
- `unknown`: Unknown error

## Integration with Dependency Injection

The ApiClient is configured in `injection_container.dart`:

```dart
@riverpod
ApiClient apiClient(ApiClientRef ref) {
  final config = EnvConfig.instance;
  
  return ApiClient(
    baseUrl: config.baseUrl,
    enableLogging: config.enableLogging,
    enableRetry: true,
    maxRetries: 3,
  );
}
```

## Next Steps

1. **Run code generation**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

2. **Test the network layer**:
   - Make test API calls
   - Verify logging works
   - Test retry logic
   - Test error handling

3. **Configure API endpoints**:
   - Update base URL in environment config
   - Set API keys if needed
   - Test authentication

## Files Created

- `lib/core/network/api_response.dart` - Response wrapper
- `lib/core/network/api_error.dart` - Error model
- `lib/core/network/interceptors/logging_interceptor.dart` - Logging
- `lib/core/network/interceptors/retry_interceptor.dart` - Retry logic
- `lib/core/network/interceptors/auth_interceptor.dart` - Authentication
- `lib/core/network/interceptors/error_interceptor.dart` - Error handling
- `lib/data/datasources/remote/api_client.dart` - Main API client
- `lib/core/network/network_example.dart` - Usage examples
- `lib/core/network/README.md` - Detailed documentation

