import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/historical_match.dart';
import '../models/historical_match_model.dart';
import 'base_cache_repository.dart';

/// Cache repository for historical matches
class HistoricalCacheRepository extends BaseCacheRepository<HistoricalMatch> {
  HistoricalCacheRepository({
    required Box<Map> box,
    required Box<Map> metadataBox,
    super.defaultTTL = const Duration(days: 7), // Historical data cached for 7 days
  }) : super(
          box: box,
          metadataBox: metadataBox,
          entityType: 'historical_match',
          cacheVersion: '1.0.0',
        );

  /// Cache historical match by ID
  Future<void> cacheHistoricalMatch(
    String matchId,
    HistoricalMatch match, {
    Duration? ttl,
  }) async {
    await cacheEntity(matchId, match, ttl: ttl);
  }

  /// Get cached historical match
  Future<HistoricalMatch?> getCachedHistoricalMatch(String matchId) async {
    return await getCachedEntity(matchId);
  }

  /// Cache historical matches by team
  Future<void> cacheTeamHistory(
    String teamId,
    List<HistoricalMatch> matches, {
    Duration? ttl,
  }) async {
    final key = 'team_history:$teamId';
    await cacheList(matches, ttl: ttl, customKey: key);
  }

  /// Get cached team history
  Future<List<HistoricalMatch>> getCachedTeamHistory(String teamId) async {
    final key = 'team_history:$teamId';
    return await getCachedList(customKey: key);
  }

  /// Cache historical matches by league and season
  Future<void> cacheLeagueSeasonHistory(
    String leagueId,
    int season,
    List<HistoricalMatch> matches, {
    Duration? ttl,
  }) async {
    final key = 'league_season:$leagueId:$season';
    await cacheList(matches, ttl: ttl, customKey: key);
  }

  /// Get cached league season history
  Future<List<HistoricalMatch>> getCachedLeagueSeasonHistory(
    String leagueId,
    int season,
  ) async {
    final key = 'league_season:$leagueId:$season';
    return await getCachedList(customKey: key);
  }

  /// Cache head-to-head matches
  Future<void> cacheHeadToHead(
    String team1Id,
    String team2Id,
    List<HistoricalMatch> matches, {
    Duration? ttl,
  }) async {
    // Sort team IDs for consistent key
    final sortedIds = [team1Id, team2Id]..sort();
    final key = 'h2h:${sortedIds[0]}:${sortedIds[1]}';
    await cacheList(matches, ttl: ttl, customKey: key);
  }

  /// Get cached head-to-head matches
  Future<List<HistoricalMatch>> getCachedHeadToHead(
    String team1Id,
    String team2Id,
  ) async {
    final sortedIds = [team1Id, team2Id]..sort();
    final key = 'h2h:${sortedIds[0]}:${sortedIds[1]}';
    return await getCachedList(customKey: key);
  }

  @override
  Map<String, dynamic> entityToJson(HistoricalMatch entity) {
    final model = HistoricalMatchModel.fromEntity(entity);
    return model.toJson();
  }

  @override
  HistoricalMatch jsonToEntity(Map<String, dynamic> json) {
    final model = HistoricalMatchModel.fromJson(json);
    return model.toEntity();
  }
}

