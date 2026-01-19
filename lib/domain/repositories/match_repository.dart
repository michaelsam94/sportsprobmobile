import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/match.dart';
import '../entities/historical_match.dart';

/// Repository interface for match operations
abstract class MatchRepository {
  /// Get live matches
  Future<Either<Failure, List<Match>>> getLiveMatches();

  /// Get upcoming matches
  Future<Either<Failure, List<Match>>> getUpcomingMatches({
    String? leagueId,
    int? limit,
  });

  /// Get finished matches
  Future<Either<Failure, List<Match>>> getFinishedMatches({
    String? leagueId,
    int? limit,
  });

  /// Get match by ID
  Future<Either<Failure, Match>> getMatchById(String matchId);

  /// Get historical matches with pagination
  Future<Either<Failure, List<HistoricalMatch>>> getHistoricalMatches({
    String? teamId,
    String? leagueId,
    int? season,
    int page = 0,
    int pageSize = 20,
  });

  /// Get team history
  Future<Either<Failure, List<HistoricalMatch>>> getTeamHistory(
    String teamId, {
    int? limit,
  });

  /// Get head-to-head matches
  Future<Either<Failure, List<HistoricalMatch>>> getHeadToHead(
    String team1Id,
    String team2Id,
  );

  /// Get match analytics/probabilities
  Future<Either<Failure, Map<String, dynamic>>> getMatchAnalytics(
    String matchId,
  );

  /// Analyze match using Gemini AI
  Future<Either<Failure, Map<String, dynamic>>> analyzeMatch({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  });

  /// Get team statistics using Gemini AI
  Future<Either<Failure, Map<String, dynamic>>> getTeamStatistics({
    required String teamName,
    String? sport,
    String? league,
  });

  /// Analyze match with context using Gemini AI
  Future<Either<Failure, Map<String, dynamic>>> analyzeMatchWithContext(
    Map<String, dynamic> matchData,
  );
}

