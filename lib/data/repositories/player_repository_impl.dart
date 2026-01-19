import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/player.dart';
import '../../domain/repositories/player_repository.dart';
import '../datasources/local/player_local_datasource.dart';
import '../datasources/remote/player_remote_datasource.dart';
import '../models/player_model.dart';

/// Implementation of PlayerRepository
class PlayerRepositoryImpl implements PlayerRepository {
  final PlayerRemoteDataSource remoteDataSource;
  final PlayerLocalDataSource localDataSource;

  PlayerRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Player>>> getPlayers({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    try {
      // Try to get from remote
      final remotePlayers = await remoteDataSource.getPlayers(
        teamId: teamId,
        leagueId: leagueId,
        season: season,
      );

      // Cache the results
      await localDataSource.cachePlayers(remotePlayers);

      // Convert models to entities
      final players = remotePlayers.map((model) => model.toEntity()).toList();
      return Right(players);
    } on ServerException catch (e) {
      // If remote fails, try cache
      try {
        final cachedPlayers = await localDataSource.getCachedPlayers();
        if (cachedPlayers.isNotEmpty) {
          final players = cachedPlayers.map((model) => model.toEntity()).toList();
          return Right(players);
        }
      } catch (_) {}

      return Left(ServerFailure(e.message, code: e.code));
    } on NetworkException catch (e) {
      // Try cache on network error
      try {
        final cachedPlayers = await localDataSource.getCachedPlayers();
        if (cachedPlayers.isNotEmpty) {
          final players = cachedPlayers.map((model) => model.toEntity()).toList();
          return Right(players);
        }
      } catch (_) {}

      return Left(NetworkFailure(e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Player>> getPlayerById(String id) async {
    try {
      final model = await remoteDataSource.getPlayerById(id);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, code: e.code));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Player>>> searchPlayers(String query) async {
    try {
      final models = await remoteDataSource.searchPlayers(query);
      final players = models.map((model) => model.toEntity()).toList();
      return Right(players);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, code: e.code));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Player>>> getCachedPlayers() async {
    try {
      final models = await localDataSource.getCachedPlayers();
      final players = models.map((model) => model.toEntity()).toList();
      return Right(players);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}

