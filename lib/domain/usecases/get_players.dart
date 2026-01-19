import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/player.dart';
import '../repositories/player_repository.dart';

/// Use case for getting players
/// Encapsulates business logic for fetching players
class GetPlayers {
  final PlayerRepository repository;

  GetPlayers(this.repository);

  /// Execute the use case
  /// Returns [List<Player>] on success, [Failure] on error
  Future<Either<Failure, List<Player>>> call({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    return await repository.getPlayers(
      teamId: teamId,
      leagueId: leagueId,
      season: season,
    );
  }
}

