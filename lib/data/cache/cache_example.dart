/// Example usage of cache service
/// 
/// This demonstrates how to use the cache service for matches and historical data

import '../../domain/entities/match.dart';
import '../../domain/entities/historical_match.dart';
import 'cache_service.dart' show CacheService, cacheService;
import 'offline_service.dart';

class CacheExample {
  final CacheService _cacheService;
  final OfflineService _offlineService;

  CacheExample({
    CacheService? providedCacheService,
    OfflineService? providedOfflineService,
  })  : _cacheService = providedCacheService ?? cacheService,
        _offlineService = providedOfflineService ?? OfflineService(providedCacheService: providedCacheService ?? cacheService);

  /// Example: Cache matches after API call
  Future<void> exampleCacheMatches() async {
    // Simulate API response
    final matches = <Match>[
      // ... matches from API
    ];

    // Cache all matches
    await _cacheService.cacheMatches(matches);

    // Cache live matches separately with shorter TTL
    final liveMatches = matches.where((m) => m.isLive).toList();
    await _cacheService.cacheLiveMatches(liveMatches);

    // Cache upcoming matches
    final upcomingMatches = matches.where((m) => m.isScheduled).toList();
    await _cacheService.cacheUpcomingMatches(upcomingMatches);
  }

  /// Example: Retrieve cached data with fallback
  Future<List<Match>> exampleGetMatchesWithFallback() async {
    try {
      // Try to get from API
      // final matches = await apiClient.getMatches();
      // await cacheService.cacheMatches(matches);
      // return matches;
      
      // For demo, return cached
      return await _cacheService.getCachedMatches();
    } catch (e) {
      // Fallback to cache
      return await _cacheService.getCachedMatches();
    }
  }

  /// Example: Cache historical data
  Future<void> exampleCacheHistoricalData() async {
    final historicalMatches = <HistoricalMatch>[
      // ... historical matches
    ];

    // Cache by team
    await _cacheService.cacheTeamHistory('team1', historicalMatches);

    // Cache by league and season
    await _cacheService.cacheLeagueSeasonHistory('league1', 2024, historicalMatches);

    // Cache head-to-head
    await _cacheService.cacheHeadToHead('team1', 'team2', historicalMatches);
  }

  /// Example: Offline access
  Future<void> exampleOfflineAccess() async {
    // Check if data available offline
    final hasData = await _offlineService.hasAnyCachedData();
    if (!hasData) {
      print('No cached data available');
      return;
    }

    // Get offline matches
    final offlineMatches = await _offlineService.getOfflineMatches();
    print('Offline matches: ${offlineMatches.length}');

    // Get offline stats
    final stats = await _offlineService.getOfflineStats();
    print('Offline stats: $stats');
  }

  /// Example: Cache management
  Future<void> exampleCacheManagement() async {
    // Clean expired entries
    final cleaned = await _cacheService.cleanExpiredCache();
    print('Cleaned $cleaned expired entries');

    // Get cache statistics
    final stats = _cacheService.getCacheStats();
    print('Cache stats: $stats');

    // Clear specific cache
    await _cacheService.clearMatchCache();

    // Clear all cache
    await _cacheService.clearAllCache();
  }

  /// Example: Custom TTL
  Future<void> exampleCustomTTL() async {
    final match = Match(
      id: '1',
      homeTeamId: 'team1',
      homeTeamName: 'Team A',
      awayTeamId: 'team2',
      awayTeamName: 'Team B',
      scheduledTime: DateTime.now(),
    );

    // Cache with custom TTL (12 hours)
    await _cacheService.cacheMatch(
      'match1',
      match,
      ttl: const Duration(hours: 12),
    );
  }
}

