// Quick test to verify API key is being read
// Run: dart run test_api_key.dart --dart-define=API_KEY=sk_IlKzMWU-0G58anib7k4goRFU9lzKmsUoiGuS7x1o8Wo

import 'lib/config/env/env_config.dart';

void main() {
  final config = EnvConfig.instance;
  print('Base URL: ${config.baseUrl}');
  print('API Key: ${config.apiKey ?? "NOT SET"}');
  print('API Key length: ${config.apiKey?.length ?? 0}');
  
  if (config.apiKey == null || config.apiKey!.isEmpty) {
    print('\n❌ ERROR: API key is not set!');
    print('Make sure to run with: --dart-define=API_KEY=sk_...');
  } else {
    print('\n✅ API key is set correctly!');
    print('First 10 chars: ${config.apiKey!.substring(0, 10)}...');
  }
}

