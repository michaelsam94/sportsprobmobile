# Quick Start Guide - Mobile App with API Key

## Your API Key

**API Key:** `sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw`

**Backend URL:** `http://13.61.32.82`

## Running the App

### Option 1: Using Scripts (Easiest)

**Windows:**
```bash
.\run_with_api_key.bat
```

**Linux/Mac:**
```bash
chmod +x run_with_api_key.sh
./run_with_api_key.sh
```

### Option 2: Manual Command

**Run on default device:**
```bash
flutter run --dart-define=API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw
```

**Run on specific device:**
```bash
flutter run -d <device_id> --dart-define=API_KEY=sk_q9kjMkI-rfftLylckSmM1wuqEoBEFrDSgiUBzZxUbVI
```

**List available devices:**
```bash
flutter devices
```

### Option 3: Build with API Key

**Android APK:**
```bash
flutter build apk --dart-define=API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw
```

**iOS:**
```bash
flutter build ios --dart-define=API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw
```

## Testing

After running the app:

1. ✅ The app should connect to the backend at `http://13.61.32.82`
2. ✅ You should see "Live Matches" screen
3. ✅ No "Unauthorized" errors
4. ✅ API calls should work successfully

## Troubleshooting

### "API key required" Error
- Make sure you're passing the API key with `--dart-define=API_KEY=...`
- Check that the API key is correct (starts with `sk_`)

### Connection Errors
- Verify the backend is running at `http://13.61.32.82`
- Check your internet connection
- For Android emulator, the URL should work as-is
- For physical device, make sure it can reach the server IP

### Still Having Issues?
Check the logs:
```bash
flutter run --dart-define=API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw --verbose
```

## API Key Details

- **Key ID:** `ipggMbnQTfOEeTw-XPjxPA`
- **Client ID:** `mobile_app`
- **Rate Limits:** 60 requests/minute, 1000 requests/hour
- **Status:** Active

## Security Reminder

⚠️ **Never commit the API key to version control!**

The API key is passed via `--dart-define` which is safe and not stored in code.

