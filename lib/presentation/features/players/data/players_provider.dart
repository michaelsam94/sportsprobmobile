import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../domain/entities/player.dart';
import '../../../../domain/usecases/get_players.dart';
import '../../../../di/injection_container.dart';

part 'players_provider.g.dart';

/// Players list provider
@riverpod
Future<List<Player>> players(PlayersRef ref, {
  String? teamId,
  String? leagueId,
  int? season,
}) async {
  final getPlayers = ref.watch(getPlayersProvider);
  final result = await getPlayers(
    teamId: teamId,
    leagueId: leagueId,
    season: season,
  );

  return result.fold(
    (failure) => throw failure,
    (players) => players,
  );
}

/// Player by ID provider
@riverpod
Future<Player> playerById(PlayerByIdRef ref, String id) async {
  // Implementation for getting single player
  // This would use GetPlayerById use case
  throw UnimplementedError();
}

