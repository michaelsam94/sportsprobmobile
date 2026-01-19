import '../../domain/entities/match.dart';
import '../../domain/entities/historical_match.dart';
import 'cache_service.dart' show CacheService, cacheService;

/// Service for offline access to cached data
class OfflineService {
  final CacheService _cacheService;

  OfflineService({CacheService? providedCacheService})
      : _cacheService = providedCacheService ?? cacheService;

  /// Check if data is available offline
  Future<bool> isDataAvailableOffline(String matchId) async {
    final match = await _cacheService.getCachedMatch(matchId);
    return match != null;
  }

  /// Get offline matches (all cached matches)
  Future<List<Match>> getOfflineMatches() async {
    return await _cacheService.getCachedMatches();
  }

  /// Get offline live matches
  Future<List<Match>> getOfflineLiveMatches() async {
    return await _cacheService.getCachedLiveMatches();
  }

  /// Get offline upcoming matches
  Future<List<Match>> getOfflineUpcomingMatches() async {
    return await _cacheService.getCachedUpcomingMatches();
  }

  /// Get offline finished matches
  Future<List<Match>> getOfflineFinishedMatches() async {
    return await _cacheService.getCachedFinishedMatches();
  }

  /// Get offline historical match
  Future<HistoricalMatch?> getOfflineHistoricalMatch(String matchId) async {
    return await _cacheService.getCachedHistoricalMatch(matchId);
  }

  /// Get offline team history
  Future<List<HistoricalMatch>> getOfflineTeamHistory(String teamId) async {
    return await _cacheService.getCachedTeamHistory(teamId);
  }

  /// Get offline league season history
  Future<List<HistoricalMatch>> getOfflineLeagueSeasonHistory(
    String leagueId,
    int season,
  ) async {
    return await _cacheService.getCachedLeagueSeasonHistory(leagueId, season);
  }

  /// Get offline head-to-head matches
  Future<List<HistoricalMatch>> getOfflineHeadToHead(
    String team1Id,
    String team2Id,
  ) async {
    return await _cacheService.getCachedHeadToHead(team1Id, team2Id);
  }

  /// Check if any cached data exists
  Future<bool> hasAnyCachedData() async {
    final matches = await getOfflineMatches();
    return matches.isNotEmpty;
  }

  /// Get cache statistics for offline mode
  Future<Map<String, dynamic>> getOfflineStats() async {
    final matches = await getOfflineMatches();
    final liveMatches = await getOfflineLiveMatches();
    final upcomingMatches = await getOfflineUpcomingMatches();
    final finishedMatches = await getOfflineFinishedMatches();

    return {
      'total_matches': matches.length,
      'live_matches': liveMatches.length,
      'upcoming_matches': upcomingMatches.length,
      'finished_matches': finishedMatches.length,
      'cache_stats': _cacheService.getCacheStats(),
    };
  }
}

