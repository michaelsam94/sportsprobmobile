import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../../domain/entities/match.dart';
import '../../domain/entities/historical_match.dart';
import '../../domain/repositories/match_repository.dart';
import '../datasources/remote/match_remote_datasource.dart';
import '../cache/cache_service.dart';

class MatchRepositoryImpl implements MatchRepository {
  final MatchRemoteDataSource remoteDataSource;
  final CacheService cacheService;

  MatchRepositoryImpl({
    required this.remoteDataSource,
    required this.cacheService,
  });

  @override
  Future<Either<Failure, List<Match>>> getLiveMatches() async {
    try {
      final matches = await remoteDataSource.getLiveMatches();
      // Cache live matches
      await cacheService.cacheLiveMatches(matches);
      return Right(matches);
    } on NetworkException catch (e) {
      // Try cache fallback
      final cached = await cacheService.getCachedLiveMatches();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(NetworkFailure(e.message));
    } catch (e) {
      // Try cache fallback
      final cached = await cacheService.getCachedLiveMatches();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Match>>> getUpcomingMatches({
    String? leagueId,
    int? limit,
  }) async {
    try {
      final matches = await remoteDataSource.getUpcomingMatches(
        leagueId: leagueId,
        limit: limit,
      );
      await cacheService.cacheUpcomingMatches(matches);
      return Right(matches);
    } on NetworkException catch (e) {
      final cached = await cacheService.getCachedUpcomingMatches();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(NetworkFailure(e.message));
    } catch (e) {
      final cached = await cacheService.getCachedUpcomingMatches();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Match>>> getFinishedMatches({
    String? leagueId,
    int? limit,
  }) async {
    try {
      final matches = await remoteDataSource.getFinishedMatches(
        leagueId: leagueId,
        limit: limit,
      );
      await cacheService.cacheFinishedMatches(matches);
      return Right(matches);
    } on NetworkException catch (e) {
      final cached = await cacheService.getCachedFinishedMatches();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(NetworkFailure(e.message));
    } catch (e) {
      final cached = await cacheService.getCachedFinishedMatches();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Match>> getMatchById(String matchId) async {
    try {
      final match = await remoteDataSource.getMatchById(matchId);
      await cacheService.cacheMatch(matchId, match);
      return Right(match);
    } on NetworkException catch (e) {
      final cached = await cacheService.getCachedMatch(matchId);
      if (cached != null) {
        return Right(cached);
      }
      return Left(NetworkFailure(e.message));
    } catch (e) {
      final cached = await cacheService.getCachedMatch(matchId);
      if (cached != null) {
        return Right(cached);
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HistoricalMatch>>> getHistoricalMatches({
    String? teamId,
    String? leagueId,
    int? season,
    int page = 0,
    int pageSize = 20,
  }) async {
    try {
      final matches = await remoteDataSource.getHistoricalMatches(
        teamId: teamId,
        leagueId: leagueId,
        season: season,
        page: page,
        pageSize: pageSize,
      );
      // Cache historical matches
      for (final match in matches) {
        await cacheService.cacheHistoricalMatch(match.id, match);
      }
      return Right(matches);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HistoricalMatch>>> getTeamHistory(
    String teamId, {
    int? limit,
  }) async {
    try {
      final matches = await remoteDataSource.getTeamHistory(teamId, limit: limit);
      await cacheService.cacheTeamHistory(teamId, matches);
      return Right(matches);
    } on NetworkException catch (e) {
      final cached = await cacheService.getCachedTeamHistory(teamId);
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(NetworkFailure(e.message));
    } catch (e) {
      final cached = await cacheService.getCachedTeamHistory(teamId);
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HistoricalMatch>>> getHeadToHead(
    String team1Id,
    String team2Id,
  ) async {
    try {
      final matches = await remoteDataSource.getHeadToHead(team1Id, team2Id);
      await cacheService.cacheHeadToHead(team1Id, team2Id, matches);
      return Right(matches);
    } on NetworkException catch (e) {
      final cached = await cacheService.getCachedHeadToHead(team1Id, team2Id);
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(NetworkFailure(e.message));
    } catch (e) {
      final cached = await cacheService.getCachedHeadToHead(team1Id, team2Id);
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getMatchAnalytics(
    String matchId,
  ) async {
    try {
      final analytics = await remoteDataSource.getMatchAnalytics(matchId);
      return Right(analytics);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> analyzeMatch({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  }) async {
    try {
      final analysis = await remoteDataSource.analyzeMatch(
        homeTeam: homeTeam,
        awayTeam: awayTeam,
        sport: sport,
        league: league,
        matchDate: matchDate,
      );
      return Right(analysis);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getTeamStatistics({
    required String teamName,
    String? sport,
    String? league,
  }) async {
    try {
      final statistics = await remoteDataSource.getTeamStatistics(
        teamName: teamName,
        sport: sport,
        league: league,
      );
      return Right(statistics);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> analyzeMatchWithContext(
    Map<String, dynamic> matchData,
  ) async {
    try {
      final analysis = await remoteDataSource.analyzeMatchWithContext(matchData);
      return Right(analysis);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

