import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../domain/entities/match.dart';
import '../../../../domain/entities/historical_match.dart';
import '../../../../core/state/async_state.dart' as app_state;
import '../../../../core/state/paginated_state.dart';
import '../../../../di/injection_container.dart';
import '../viewmodels/match_view_model.dart';

part 'match_providers.g.dart';

/// Live matches provider
@riverpod
class LiveMatches extends _$LiveMatches {
  @override
  app_state.AsyncState<List<Match>> build() {
    return const app_state.AsyncInitial();
  }

  Future<void> load() async {
    state = const app_state.AsyncLoading();
    final repository = await ref.watch(matchRepositoryProvider.future);
    final result = await repository.getLiveMatches();
    result.fold(
      (failure) => state = app_state.AsyncError(failure.message),
      (matches) => state = app_state.AsyncSuccess(matches),
    );
  }

  Future<void> refresh() async {
    await load();
  }
}

/// Match details provider
@riverpod
class MatchDetails extends _$MatchDetails {
  @override
  app_state.AsyncState<Match> build(String matchId) {
    return const app_state.AsyncInitial();
  }

  Future<void> load() async {
    state = const app_state.AsyncLoading();
    final repository = await ref.watch(matchRepositoryProvider.future);
    final result = await repository.getMatchById(matchId);
    result.fold(
      (failure) => state = app_state.AsyncError(failure.message),
      (match) => state = app_state.AsyncSuccess(match),
    );
  }

  Future<void> refresh() async {
    await load();
  }
}

/// Match analytics provider
@riverpod
class MatchAnalytics extends _$MatchAnalytics {
  @override
  app_state.AsyncState<Map<String, dynamic>> build(String matchId) {
    return const app_state.AsyncInitial();
  }

  Future<void> load() async {
    state = const app_state.AsyncLoading();
    final repository = await ref.watch(matchRepositoryProvider.future);
    final result = await repository.getMatchAnalytics(matchId);
    result.fold(
      (failure) => state = app_state.AsyncError(failure.message),
      (analytics) => state = app_state.AsyncSuccess(analytics),
    );
  }

  Future<void> refresh() async {
    await load();
  }
}

/// Historical matches provider (paginated)
@riverpod
class HistoricalMatches extends _$HistoricalMatches {
  String? _teamId;
  String? _leagueId;
  int? _season;

  @override
  PaginatedState<HistoricalMatch> build({
    String? teamId,
    String? leagueId,
    int? season,
  }) {
    _teamId = teamId;
    _leagueId = leagueId;
    _season = season;
    return PaginatedState.initial();
  }

  Future<void> load({bool refresh = false}) async {
    if (refresh) {
      state = state.refresh();
    } else {
      state = state.copyWithLoading();
    }

    final repository = await ref.watch(matchRepositoryProvider.future);
    final page = refresh ? 0 : state.currentPage;
    
    final result = await repository.getHistoricalMatches(
      teamId: _teamId,
      leagueId: _leagueId,
      season: _season,
      page: page,
      pageSize: state.pageSize,
    );

    result.fold(
      (failure) => state = state.copyWithError(failure.message),
      (matches) {
        final hasMore = matches.length == state.pageSize;
        if (refresh) {
          state = state.copyWithSuccess(
            newItems: matches,
            hasMore: hasMore,
            page: 0,
          );
        } else {
          state = state.appendItems(
            newItems: matches,
            hasMore: hasMore,
            page: page + 1,
          );
        }
      },
    );
  }

  Future<void> loadMore() async {
    if (!state.canLoadMore) return;

    state = state.copyWithLoadingMore();
    final repository = await ref.watch(matchRepositoryProvider.future);
    
    final result = await repository.getHistoricalMatches(
      teamId: _teamId,
      leagueId: _leagueId,
      season: _season,
      page: state.currentPage + 1,
      pageSize: state.pageSize,
    );

    result.fold(
      (failure) => state = state.copyWithError(failure.message),
      (matches) {
        final hasMore = matches.length == state.pageSize;
        state = state.appendItems(
          newItems: matches,
          hasMore: hasMore,
        );
      },
    );
  }

  Future<void> refresh() async {
    await load(refresh: true);
  }
}

/// Match view model provider
@riverpod
MatchViewModel matchViewModel(MatchViewModelRef ref) {
  return MatchViewModel(ref);
}

/// Gemini AI Match Analysis Provider
@riverpod
class GeminiMatchAnalysis extends _$GeminiMatchAnalysis {
  String? _homeTeam;
  String? _awayTeam;
  String? _sport;
  String? _league;
  String? _matchDate;

  @override
  app_state.AsyncState<Map<String, dynamic>> build({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  }) {
    _homeTeam = homeTeam;
    _awayTeam = awayTeam;
    _sport = sport;
    _league = league;
    _matchDate = matchDate;
    return const app_state.AsyncInitial();
  }

  Future<void> load() async {
    // Prevent multiple simultaneous loads
    if (state is app_state.AsyncLoading) {
      debugPrint('GeminiMatchAnalysis - Already loading, skipping duplicate load request');
      return;
    }
    
    state = const app_state.AsyncLoading();
    try {
      final repository = await ref.watch(matchRepositoryProvider.future);
      final result = await repository.analyzeMatch(
        homeTeam: _homeTeam!,
        awayTeam: _awayTeam!,
        sport: _sport,
        league: _league,
        matchDate: _matchDate,
      );
      result.fold(
        (failure) {
          debugPrint('GeminiMatchAnalysis - Error: ${failure.message}');
          state = app_state.AsyncError(failure.message);
        },
        (analysis) {
          debugPrint('GeminiMatchAnalysis - ✅ Success! Keys: ${analysis.keys.toList()}');
          debugPrint('GeminiMatchAnalysis - Analysis length: ${analysis.length}');
          debugPrint('GeminiMatchAnalysis - Setting state to AsyncSuccess...');
          state = app_state.AsyncSuccess(analysis);
          debugPrint('GeminiMatchAnalysis - State updated! Current state: ${state.runtimeType}');
        },
      );
    } catch (e, stackTrace) {
      debugPrint('GeminiMatchAnalysis - Exception: $e');
      debugPrint('GeminiMatchAnalysis - StackTrace: $stackTrace');
      state = app_state.AsyncError(e.toString());
    }
  }

  Future<void> refresh() async {
    await load();
  }
}

/// Gemini AI Team Statistics Provider
@riverpod
class GeminiTeamStatistics extends _$GeminiTeamStatistics {
  String? _teamName;
  String? _sport;
  String? _league;

  @override
  app_state.AsyncState<Map<String, dynamic>> build({
    required String teamName,
    String? sport,
    String? league,
  }) {
    _teamName = teamName;
    _sport = sport;
    _league = league;
    return const app_state.AsyncInitial();
  }

  Future<void> load() async {
    state = const app_state.AsyncLoading();
    final repository = await ref.watch(matchRepositoryProvider.future);
    final result = await repository.getTeamStatistics(
      teamName: _teamName!,
      sport: _sport,
      league: _league,
    );
    result.fold(
      (failure) => state = app_state.AsyncError(failure.message),
      (statistics) => state = app_state.AsyncSuccess(statistics),
    );
  }

  Future<void> refresh() async {
    await load();
  }
}

/// Gemini AI Match Analysis with Context Provider
@riverpod
class GeminiMatchAnalysisWithContext extends _$GeminiMatchAnalysisWithContext {
  @override
  late final Map<String, dynamic> matchData;

  @override
  app_state.AsyncState<Map<String, dynamic>> build(Map<String, dynamic> matchData) {
    this.matchData = matchData;
    return const app_state.AsyncInitial();
  }

  Future<void> load() async {
    state = const app_state.AsyncLoading();
    final repository = await ref.watch(matchRepositoryProvider.future);
    final result = await repository.analyzeMatchWithContext(matchData);
    result.fold(
      (failure) => state = app_state.AsyncError(failure.message),
      (analysis) => state = app_state.AsyncSuccess(analysis),
    );
  }

  Future<void> refresh() async {
    await load();
  }
}

