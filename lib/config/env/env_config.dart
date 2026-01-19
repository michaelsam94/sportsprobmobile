/// Environment configuration
/// This file determines which environment to use based on build flavor
abstract class EnvConfig {
  static const String _environment = String.fromEnvironment(
    'ENV',
    defaultValue: 'dev',
  );

  static EnvConfig get instance {
    switch (_environment) {
      case 'prod':
        return ProdEnv();
      case 'dev':
      default:
        return DevEnv();
    }
  }

  String get baseUrl;
  String? get apiKey;
  bool get enableLogging;
  Duration get cacheTimeout;
}

/// Development environment
class DevEnv implements EnvConfig {
  @override
  String get baseUrl {
    // For Android emulator, use 10.0.2.2 instead of localhost
    // For iOS simulator, use localhost
    // For physical device, use your computer's IP address
    // You can also use environment variable: BASE_URL
    const String? envUrl = String.fromEnvironment('BASE_URL');
    if (envUrl != null && envUrl.isNotEmpty) {
      return envUrl;
    }
    // Default: Production server (change to http://10.0.2.2:8000 for local development)
    return 'http://13.61.32.82';
  }

  @override
  String? get apiKey {
    // Get API key from environment variable
    const String? envApiKey = String.fromEnvironment('API_KEY');
    if (envApiKey != null && envApiKey.isNotEmpty) {
      return envApiKey;
    }
    // TEMPORARY: Hardcoded API key for testing (REMOVE BEFORE COMMITTING!)
    // TODO: Remove this and use environment variable only
    return 'sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw';
  }

  @override
  bool get enableLogging => true;

  @override
  Duration get cacheTimeout => const Duration(minutes: 5);
}

/// Production environment
class ProdEnv implements EnvConfig {
  @override
  String get baseUrl {
    // Use environment variable if provided, otherwise use production server
    const String? envUrl = String.fromEnvironment('BASE_URL');
    if (envUrl != null && envUrl.isNotEmpty) {
      return envUrl;
    }
    // Production server URL
    return 'http://13.61.32.82';
  }

  @override
  String? get apiKey {
    // Get API key from environment variable
    const String? envApiKey = String.fromEnvironment('API_KEY');
    if (envApiKey != null && envApiKey.isNotEmpty) {
      return envApiKey;
    }
    // TEMPORARY: Hardcoded API key for testing (REMOVE BEFORE COMMITTING!)
    // TODO: Remove this and use environment variable only
    return 'sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw';
  }

  @override
  bool get enableLogging => false;

  @override
  Duration get cacheTimeout => const Duration(hours: 1);
}

