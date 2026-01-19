# Network Layer Documentation

## Overview

The network layer provides a robust, production-ready HTTP client using Dio with comprehensive error handling, logging, retry logic, and response normalization.

## Components

### 1. ApiClient
Main HTTP client class that wraps Dio with custom interceptors and response handling.

### 2. ApiResponse
Normalized response wrapper that provides a consistent interface for all API responses.

### 3. ApiError
Error model that categorizes different types of API errors for better error handling.

### 4. Interceptors

#### LoggingInterceptor
- Logs all requests and responses
- Only active when logging is enabled in environment config
- Provides detailed request/response information

#### RetryInterceptor
- Automatically retries failed requests
- Exponential backoff delay
- Configurable max retries
- Retries on network errors and specific status codes (408, 429, 500, 502, 503, 504)

#### AuthInterceptor
- Adds API keys and authentication tokens to requests
- Supports both `Authorization` header and `X-API-Key` header
- Can be updated dynamically

#### ErrorInterceptor
- Converts DioException to ApiError
- Provides consistent error handling across the app

## Usage

### Basic GET Request

```dart
final apiClient = ApiClient();

final response = await apiClient.get<List<PlayerModel>>(
  '/api/v1/players',
  queryParameters: {'team_id': '123'},
  parser: (data) {
    // Parse response data
    final List<dynamic> players = data['data'];
    return players.map((json) => PlayerModel.fromJson(json)).toList();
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
apiClient.setApiKey('your-api-key');

// Or set auth token
apiClient.setAuthToken('your-token');

// Clear authentication
apiClient.clearAuth();
```

### Error Handling

```dart
final response = await apiClient.get('/api/v1/players');

if (response.isError) {
  // Handle error
  print('Status Code: ${response.statusCode}');
  print('Message: ${response.message}');
  if (response.errors != null) {
    // Handle validation errors
    print('Errors: ${response.errors}');
  }
}
```

## Response Formats Supported

The ApiClient normalizes different response formats:

1. **Standard format**: `{ "data": [...], "message": "..." }`
2. **Results format**: `{ "results": [...], "count": 10 }`
3. **Direct array**: `[...]`
4. **Direct object**: `{ ... }`

## Timeout Configuration

Default timeouts:
- Connect timeout: 30 seconds
- Receive timeout: 30 seconds
- Send timeout: 30 seconds

Can be customized when creating ApiClient:

```dart
final apiClient = ApiClient(
  connectTimeout: Duration(seconds: 60),
  receiveTimeout: Duration(seconds: 60),
);
```

## Retry Configuration

Default retry settings:
- Max retries: 3
- Retry delay: 1 second (with exponential backoff)
- Retryable status codes: 408, 429, 500, 502, 503, 504

Can be customized:

```dart
final apiClient = ApiClient(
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

## Best Practices

1. **Always use the parser parameter** for type-safe response parsing
2. **Check response.isSuccess** before accessing response.data
3. **Handle errors gracefully** with user-friendly messages
4. **Use ApiResponse** for consistent error handling
5. **Set authentication** before making requests
6. **Cancel requests** when widgets are disposed

## Example: Complete Flow

```dart
class PlayersService {
  final ApiClient apiClient;

  PlayersService(this.apiClient);

  Future<List<Player>> getPlayers({String? teamId}) async {
    try {
      final response = await apiClient.get<List<PlayerModel>>(
        '/api/v1/players',
        queryParameters: teamId != null ? {'team_id': teamId} : null,
        parser: (data) {
          final List<dynamic> players = data is List 
              ? data 
              : data['data'] as List<dynamic>;
          return players
              .map((json) => PlayerModel.fromJson(json))
              .toList();
        },
      );

      if (response.isSuccess && response.data != null) {
        return response.data!.map((model) => model.toEntity()).toList();
      } else {
        throw Exception(response.message ?? 'Failed to fetch players');
      }
    } catch (e) {
      // Handle error
      rethrow;
    }
  }
}
```

