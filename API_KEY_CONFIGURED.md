# API Key Configuration

## Your API Key

**API Key:** `sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw`

**Key Details:**
- Key ID: `ipggMbnQTfOEeTw-XPjxPA`
- Name: Mobile App Key
- Client ID: `mobile_app`
- Rate Limit: 60 requests/minute, 1000 requests/hour
- Status: Active

## How to Use

### Method 1: Environment Variable (Recommended)

Run the app with the API key:

```bash
flutter run --dart-define=API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw
```

For building:

```bash
# Android
flutter build apk --dart-define=API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw

# iOS
flutter build ios --dart-define=API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw
```

### Method 2: Temporary Hardcode (For Testing Only)

You can temporarily hardcode it in `lib/config/env/env_config.dart`:

```dart
@override
String? get apiKey => 'sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw';
```

**⚠️ Remember to remove this before committing to version control!**

### Method 3: Programmatic (Runtime)

You can also set it programmatically in your app:

```dart
import 'package:sportprobs/data/datasources/remote/api_client.dart';
import 'package:sportprobs/di/injection_container.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// In your app initialization
final apiClient = ref.read(apiClientProvider);
apiClient.setApiKey('sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw');
```

## Testing

After setting the API key, test it by running the app and checking if API calls work:

1. The app should successfully fetch live matches
2. No "Unauthorized" or "API key required" errors
3. Check the network logs to verify the API key is being sent

## Security Notes

- **Never commit API keys to version control**
- Use environment variables for production
- Rotate keys if compromised
- This key has rate limits: 60 req/min, 1000 req/hour

