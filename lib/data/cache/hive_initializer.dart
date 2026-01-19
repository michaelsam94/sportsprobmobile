import 'package:hive_flutter/hive_flutter.dart';

/// Hive box names
class HiveBoxes {
  static const String leagues = 'leagues';
  static const String teams = 'teams';
  static const String matches = 'matches';
  static const String matchStats = 'match_stats';
  static const String historicalMatches = 'historical_matches';
  static const String probabilityResults = 'probability_results';
  static const String players = 'players';
  static const String cacheMetadata = 'cache_metadata';
}

/// Hive cache initializer
class HiveInitializer {
  static bool _initialized = false;

  /// Initialize Hive with all adapters and boxes
  static Future<void> initialize() async {
    if (_initialized) return;

    // Initialize Hive Flutter
    await Hive.initFlutter();

    // Register type adapters
    // Note: For complex types, you may need to create custom adapters
    // For now, we'll use Map-based storage with JSON serialization

    _initialized = true;
  }

  /// Open all required boxes
  static Future<void> openBoxes() async {
    await Hive.openBox<Map>(HiveBoxes.leagues);
    await Hive.openBox<Map>(HiveBoxes.teams);
    await Hive.openBox<Map>(HiveBoxes.matches);
    await Hive.openBox<Map>(HiveBoxes.matchStats);
    await Hive.openBox<Map>(HiveBoxes.historicalMatches);
    await Hive.openBox<Map>(HiveBoxes.probabilityResults);
    await Hive.openBox<Map>(HiveBoxes.players);
    await Hive.openBox<Map>(HiveBoxes.cacheMetadata);
  }

  /// Close all boxes
  static Future<void> closeBoxes() async {
    await Hive.close();
    _initialized = false;
  }

  /// Clear all cached data
  static Future<void> clearAllCache() async {
    final boxes = [
      HiveBoxes.leagues,
      HiveBoxes.teams,
      HiveBoxes.matches,
      HiveBoxes.matchStats,
      HiveBoxes.historicalMatches,
      HiveBoxes.probabilityResults,
      HiveBoxes.players,
      HiveBoxes.cacheMetadata,
    ];

    for (final boxName in boxes) {
      final box = Hive.box<Map>(boxName);
      await box.clear();
    }
  }

  /// Get box size in bytes (approximate)
  static int getBoxSize(String boxName) {
    final box = Hive.box<Map>(boxName);
    return box.length;
  }

  /// Get total cache size
  static int getTotalCacheSize() {
    final boxes = [
      HiveBoxes.leagues,
      HiveBoxes.teams,
      HiveBoxes.matches,
      HiveBoxes.matchStats,
      HiveBoxes.historicalMatches,
      HiveBoxes.probabilityResults,
      HiveBoxes.players,
    ];

    return boxes.fold(0, (sum, boxName) => sum + getBoxSize(boxName));
  }
}

