# API Key Setup Guide

The Sports Analytics API requires an API key for authentication. This guide explains how to obtain and configure an API key for the mobile app.

## Backend API Key Requirements

The backend expects the API key in one of these formats:
- `Authorization: ApiKey <key>` header
- `Authorization: Bearer <key>` header
- `X-API-Key: <key>` header

## Creating an API Key

### Option 1: Using Admin Endpoint (Recommended)

1. You need an admin token to create API keys. Check your backend configuration for `ADMIN_TOKEN`.

2. Create an API key using the admin endpoint:
```bash
curl -X POST "http://13.61.32.82/api/v1/security/api-keys" \
  -H "Authorization: Bearer YOUR_ADMIN_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Mobile App Key",
    "client_id": "mobile_app",
    "rate_limit_per_minute": 60,
    "rate_limit_per_hour": 1000
  }'
```

3. The response will include the `api_key` field - **save this immediately** as it's only shown once:
```json
{
  "api_key": "sk_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
  "key_info": {
    "key_id": "...",
    "name": "Mobile App Key",
    "client_id": "mobile_app",
    ...
  }
}
```

### Option 2: Direct Backend Access

If you have direct access to the backend server, you can create a key programmatically or check existing keys in the `app/config/api_keys.json` file.

## Configuring the Mobile App

### Method 1: Environment Variable (Recommended for Production)

Set the API key as an environment variable when building the app:

**For Android:**
```bash
flutter build apk --dart-define=API_KEY=sk_your_api_key_here
```

**For iOS:**
```bash
flutter build ios --dart-define=API_KEY=sk_your_api_key_here
```

**For Development:**
```bash
flutter run --dart-define=API_KEY=sk_your_api_key_here
```

### Method 2: Programmatic Configuration

You can also set the API key programmatically in your app initialization:

```dart
import 'package:sportprobs/data/datasources/remote/api_client.dart';
import 'package:sportprobs/di/injection_container.dart';

// Get the API client
final apiClient = ref.read(apiClientProvider);

// Set the API key
apiClient.setApiKey('sk_your_api_key_here');
```

### Method 3: Update EnvConfig Directly (Not Recommended)

You can temporarily hardcode the API key in `lib/config/env/env_config.dart`:

```dart
@override
String? get apiKey => 'sk_your_api_key_here';
```

**⚠️ Warning:** Never commit API keys to version control!

## Testing the API Key

After setting the API key, test it by making a request:

```dart
// The API client will automatically include the API key in requests
final response = await apiClient.get('/api/v1/matches/live');
```

## Troubleshooting

### "API key required" Error

1. Verify the API key is set correctly:
   - Check environment variable: `String.fromEnvironment('API_KEY')`
   - Check if `apiClient.setApiKey()` was called
   - Check `EnvConfig.instance.apiKey`

2. Verify the API key format:
   - Should start with `sk_`
   - Should be the plain text key (not hashed)

3. Check backend logs for authentication errors

### "Invalid API key" Error

1. Verify the API key exists in the backend
2. Check if the key has been revoked
3. Check if the key has expired
4. Verify you're using the correct key (not the key_id)

## Security Best Practices

1. **Never commit API keys to version control**
2. Use environment variables for API keys
3. Rotate API keys periodically
4. Use different keys for development and production
5. Revoke unused or compromised keys immediately

## Base URL Configuration

The base URL is already configured to `http://13.61.32.82` for both dev and production environments. You can override it using:

```bash
flutter run --dart-define=BASE_URL=http://your-server-url
```

