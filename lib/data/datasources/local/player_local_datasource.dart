import 'package:hive/hive.dart';
import '../../models/player_model.dart';

/// Local data source for players using Hive
abstract class PlayerLocalDataSource {
  Future<List<PlayerModel>> getCachedPlayers();
  Future<void> cachePlayers(List<PlayerModel> players);
  Future<void> clearCache();
}

class PlayerLocalDataSourceImpl implements PlayerLocalDataSource {
  final Box<Map> playerBox;
  static const String _cacheKey = 'cached_players';
  static const String _cacheTimestampKey = 'cache_timestamp';
  static const Duration _cacheValidity = Duration(hours: 1);

  PlayerLocalDataSourceImpl({required this.playerBox});

  @override
  Future<List<PlayerModel>> getCachedPlayers() async {
    try {
      final cachedData = playerBox.get(_cacheKey);
      if (cachedData == null) {
        return [];
      }

      final timestamp = playerBox.get(_cacheTimestampKey) as int?;
      if (timestamp != null) {
        final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
        final now = DateTime.now();
        if (now.difference(cacheTime) > _cacheValidity) {
          // Cache expired
          await clearCache();
          return [];
        }
      }

      final List<dynamic> playersJson = cachedData['players'] as List<dynamic>;
      return playersJson
          .map((json) => PlayerModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> cachePlayers(List<PlayerModel> players) async {
    try {
      final playersJson = players.map((p) => p.toJson()).toList();
      await playerBox.put(_cacheKey, {'players': playersJson});
      await playerBox.put(_cacheTimestampKey, {'timestamp': DateTime.now().millisecondsSinceEpoch});
    } catch (e) {
      // Handle error
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      await playerBox.delete(_cacheKey);
      await playerBox.delete(_cacheTimestampKey);
    } catch (e) {
      // Handle error
    }
  }
}

