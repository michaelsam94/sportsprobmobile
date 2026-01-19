import 'package:riverpod/riverpod.dart';
import '../../../../domain/entities/match.dart';
import '../../../../domain/entities/historical_match.dart';
import '../../../../core/state/async_state.dart' as app_state;
import '../../../../core/state/paginated_state.dart';
import '../providers/match_providers.dart';

/// View model for match-related operations
class MatchViewModel {
  final Ref ref;

  MatchViewModel(this.ref);

  /// Load live matches
  Future<void> loadLiveMatches() async {
    await ref.read(liveMatchesProvider.notifier).load();
  }

  /// Refresh live matches
  Future<void> refreshLiveMatches() async {
    await ref.read(liveMatchesProvider.notifier).refresh();
  }

  /// Get live matches state
  app_state.AsyncState<List<Match>> get liveMatchesState => ref.read(liveMatchesProvider);

  /// Load match details
  Future<void> loadMatchDetails(String matchId) async {
    await ref.read(matchDetailsProvider(matchId).notifier).load();
  }

  /// Refresh match details
  Future<void> refreshMatchDetails(String matchId) async {
    await ref.read(matchDetailsProvider(matchId).notifier).refresh();
  }

  /// Get match details state
  app_state.AsyncState<Match> getMatchDetailsState(String matchId) {
    return ref.read(matchDetailsProvider(matchId));
  }

  /// Load match analytics
  Future<void> loadMatchAnalytics(String matchId) async {
    await ref.read(matchAnalyticsProvider(matchId).notifier).load();
  }

  /// Refresh match analytics
  Future<void> refreshMatchAnalytics(String matchId) async {
    await ref.read(matchAnalyticsProvider(matchId).notifier).refresh();
  }

  /// Get match analytics state
  app_state.AsyncState<Map<String, dynamic>> getMatchAnalyticsState(String matchId) {
    return ref.read(matchAnalyticsProvider(matchId));
  }

  /// Load historical matches
  Future<void> loadHistoricalMatches({
    String? teamId,
    String? leagueId,
    int? season,
    bool refresh = false,
  }) async {
    await ref.read(
      historicalMatchesProvider(
        teamId: teamId,
        leagueId: leagueId,
        season: season,
      ).notifier,
    ).load(refresh: refresh);
  }

  /// Load more historical matches (pagination)
  Future<void> loadMoreHistoricalMatches({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    await ref.read(
      historicalMatchesProvider(
        teamId: teamId,
        leagueId: leagueId,
        season: season,
      ).notifier,
    ).loadMore();
  }

  /// Refresh historical matches
  Future<void> refreshHistoricalMatches({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    await ref.read(
      historicalMatchesProvider(
        teamId: teamId,
        leagueId: leagueId,
        season: season,
      ).notifier,
    ).refresh();
  }

  /// Get historical matches state
  PaginatedState<HistoricalMatch> getHistoricalMatchesState({
    String? teamId,
    String? leagueId,
    int? season,
  }) {
    return ref.read(
      historicalMatchesProvider(
        teamId: teamId,
        leagueId: leagueId,
        season: season,
      ),
    );
  }
}

