import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/match.dart';
import '../models/match_model.dart';
import 'base_cache_repository.dart';

/// Cache repository for matches
class MatchCacheRepository extends BaseCacheRepository<Match> {
  MatchCacheRepository({
    required Box<Map> box,
    required Box<Map> metadataBox,
    super.defaultTTL = const Duration(hours: 6), // Matches cache for 6 hours
  }) : super(
          box: box,
          metadataBox: metadataBox,
          entityType: 'match',
          cacheVersion: '1.0.0',
        );

  /// Cache match by ID
  Future<void> cacheMatch(String matchId, Match match, {Duration? ttl}) async {
    await cacheEntity(matchId, match, ttl: ttl);
  }

  /// Get cached match
  Future<Match?> getCachedMatch(String matchId) async {
    return await getCachedEntity(matchId);
  }

  /// Cache matches list
  Future<void> cacheMatches(
    List<Match> matches, {
    Duration? ttl,
    String? filterKey, // e.g., 'live', 'upcoming', 'finished'
  }) async {
    final key = filterKey != null ? '${getListCacheKey()}:$filterKey' : getListCacheKey();
    await cacheList(matches, ttl: ttl, customKey: key);
  }

  /// Get cached matches list
  Future<List<Match>> getCachedMatches({String? filterKey}) async {
    final key = filterKey != null ? '${getListCacheKey()}:$filterKey' : getListCacheKey();
    return await getCachedList(customKey: key);
  }

  /// Cache live matches
  Future<void> cacheLiveMatches(List<Match> matches, {Duration? ttl}) async {
    // Live matches have shorter TTL (5 minutes)
    await cacheMatches(
      matches,
      ttl: ttl ?? const Duration(minutes: 5),
      filterKey: 'live',
    );
  }

  /// Get cached live matches
  Future<List<Match>> getCachedLiveMatches() async {
    return await getCachedMatches(filterKey: 'live');
  }

  /// Cache upcoming matches
  Future<void> cacheUpcomingMatches(List<Match> matches, {Duration? ttl}) async {
    await cacheMatches(
      matches,
      ttl: ttl ?? const Duration(hours: 1),
      filterKey: 'upcoming',
    );
  }

  /// Get cached upcoming matches
  Future<List<Match>> getCachedUpcomingMatches() async {
    return await getCachedMatches(filterKey: 'upcoming');
  }

  /// Cache finished matches
  Future<void> cacheFinishedMatches(List<Match> matches, {Duration? ttl}) async {
    // Finished matches can be cached longer (24 hours)
    await cacheMatches(
      matches,
      ttl: ttl ?? const Duration(hours: 24),
      filterKey: 'finished',
    );
  }

  /// Get cached finished matches
  Future<List<Match>> getCachedFinishedMatches() async {
    return await getCachedMatches(filterKey: 'finished');
  }

  @override
  Map<String, dynamic> entityToJson(Match entity) {
    final model = MatchModel.fromEntity(entity);
    return model.toJson();
  }

  @override
  Match jsonToEntity(Map<String, dynamic> json) {
    final model = MatchModel.fromJson(json);
    return model.toEntity();
  }
}

