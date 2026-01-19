import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/match.dart';
import '../../domain/entities/historical_match.dart';
import 'hive_initializer.dart';
import 'match_cache_repository.dart';
import 'historical_cache_repository.dart';

/// Unified cache service for all entities
class CacheService {
  late final MatchCacheRepository _matchCache;
  late final HistoricalCacheRepository _historicalCache;

  bool _initialized = false;

  /// Initialize cache service
  Future<void> initialize() async {
    if (_initialized) return;

    // Initialize Hive
    await HiveInitializer.initialize();
    await HiveInitializer.openBoxes();

    // Initialize repositories
    final matchBox = Hive.box<Map>(HiveBoxes.matches);
    final historicalBox = Hive.box<Map>(HiveBoxes.historicalMatches);
    final metadataBox = Hive.box<Map>(HiveBoxes.cacheMetadata);

    _matchCache = MatchCacheRepository(
      box: matchBox,
      metadataBox: metadataBox,
    );

    _historicalCache = HistoricalCacheRepository(
      box: historicalBox,
      metadataBox: metadataBox,
    );

    _initialized = true;
  }

  /// Match cache operations
  Future<void> cacheMatch(String matchId, Match match, {Duration? ttl}) async {
    await _matchCache.cacheMatch(matchId, match, ttl: ttl);
  }

  Future<Match?> getCachedMatch(String matchId) async {
    return await _matchCache.getCachedMatch(matchId);
  }

  Future<void> cacheMatches(List<Match> matches, {Duration? ttl}) async {
    await _matchCache.cacheMatches(matches, ttl: ttl);
  }

  Future<List<Match>> getCachedMatches() async {
    return await _matchCache.getCachedMatches();
  }

  Future<void> cacheLiveMatches(List<Match> matches, {Duration? ttl}) async {
    await _matchCache.cacheLiveMatches(matches, ttl: ttl);
  }

  Future<List<Match>> getCachedLiveMatches() async {
    return await _matchCache.getCachedLiveMatches();
  }

  Future<void> cacheUpcomingMatches(List<Match> matches, {Duration? ttl}) async {
    await _matchCache.cacheUpcomingMatches(matches, ttl: ttl);
  }

  Future<List<Match>> getCachedUpcomingMatches() async {
    return await _matchCache.getCachedUpcomingMatches();
  }

  Future<void> cacheFinishedMatches(List<Match> matches, {Duration? ttl}) async {
    await _matchCache.cacheFinishedMatches(matches, ttl: ttl);
  }

  Future<List<Match>> getCachedFinishedMatches() async {
    return await _matchCache.getCachedFinishedMatches();
  }

  /// Historical match cache operations
  Future<void> cacheHistoricalMatch(
    String matchId,
    HistoricalMatch match, {
    Duration? ttl,
  }) async {
    await _historicalCache.cacheHistoricalMatch(matchId, match, ttl: ttl);
  }

  Future<HistoricalMatch?> getCachedHistoricalMatch(String matchId) async {
    return await _historicalCache.getCachedHistoricalMatch(matchId);
  }

  Future<void> cacheTeamHistory(
    String teamId,
    List<HistoricalMatch> matches, {
    Duration? ttl,
  }) async {
    await _historicalCache.cacheTeamHistory(teamId, matches, ttl: ttl);
  }

  Future<List<HistoricalMatch>> getCachedTeamHistory(String teamId) async {
    return await _historicalCache.getCachedTeamHistory(teamId);
  }

  Future<void> cacheLeagueSeasonHistory(
    String leagueId,
    int season,
    List<HistoricalMatch> matches, {
    Duration? ttl,
  }) async {
    await _historicalCache.cacheLeagueSeasonHistory(
      leagueId,
      season,
      matches,
      ttl: ttl,
    );
  }

  Future<List<HistoricalMatch>> getCachedLeagueSeasonHistory(
    String leagueId,
    int season,
  ) async {
    return await _historicalCache.getCachedLeagueSeasonHistory(leagueId, season);
  }

  Future<void> cacheHeadToHead(
    String team1Id,
    String team2Id,
    List<HistoricalMatch> matches, {
    Duration? ttl,
  }) async {
    await _historicalCache.cacheHeadToHead(team1Id, team2Id, matches, ttl: ttl);
  }

  Future<List<HistoricalMatch>> getCachedHeadToHead(
    String team1Id,
    String team2Id,
  ) async {
    return await _historicalCache.getCachedHeadToHead(team1Id, team2Id);
  }

  /// Cache management
  Future<void> clearMatchCache() async {
    await _matchCache.clearAll();
  }

  Future<void> clearHistoricalCache() async {
    await _historicalCache.clearAll();
  }

  Future<void> clearAllCache() async {
    await HiveInitializer.clearAllCache();
  }

  /// Clean expired cache entries
  Future<int> cleanExpiredCache() async {
    final matchCleaned = await _matchCache.cleanExpired();
    final historicalCleaned = await _historicalCache.cleanExpired();
    return matchCleaned + historicalCleaned;
  }

  /// Get cache statistics
  Map<String, dynamic> getCacheStats() {
    return {
      'matches': {
        'box_size': HiveInitializer.getBoxSize(HiveBoxes.matches),
      },
      'historical_matches': {
        'box_size': HiveInitializer.getBoxSize(HiveBoxes.historicalMatches),
      },
      'total_size': HiveInitializer.getTotalCacheSize(),
    };
  }
}

/// Global cache service instance
final cacheService = CacheService();

