import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/player.dart';

/// Repository interface for player operations
/// This is a contract that data layer must implement
abstract class PlayerRepository {
  /// Get all players
  /// Returns [List<Player>] on success, [Failure] on error
  Future<Either<Failure, List<Player>>> getPlayers({
    String? teamId,
    String? leagueId,
    int? season,
  });

  /// Get player by ID
  /// Returns [Player] on success, [Failure] on error
  Future<Either<Failure, Player>> getPlayerById(String id);

  /// Search players by name
  /// Returns [List<Player>] on success, [Failure] on error
  Future<Either<Failure, List<Player>>> searchPlayers(String query);

  /// Get cached players (if available)
  /// Returns [List<Player>] on success, [Failure] on error
  Future<Either<Failure, List<Player>>> getCachedPlayers();
}

