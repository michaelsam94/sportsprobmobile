import '../../../core/errors/exceptions.dart';
import '../../models/player_model.dart';
import 'api_client.dart';

/// Remote data source for players
abstract class PlayerRemoteDataSource {
  Future<List<PlayerModel>> getPlayers({
    String? teamId,
    String? leagueId,
    int? season,
  });
  Future<PlayerModel> getPlayerById(String id);
  Future<List<PlayerModel>> searchPlayers(String query);
}

class PlayerRemoteDataSourceImpl implements PlayerRemoteDataSource {
  final ApiClient apiClient;

  PlayerRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<PlayerModel>> getPlayers({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (teamId != null) queryParams['team_id'] = teamId;
      if (leagueId != null) queryParams['league_id'] = leagueId;
      if (season != null) queryParams['season'] = season;

      final response = await apiClient.get<List<PlayerModel>>(
        '/api/v1/players',
        queryParameters: queryParams,
        parser: (data) {
          // Handle different response formats
          List<dynamic> playersList;
          
          if (data is List) {
            playersList = data;
          } else if (data is Map<String, dynamic> && data.containsKey('data')) {
            playersList = data['data'] as List<dynamic>;
          } else if (data is Map<String, dynamic> && data.containsKey('results')) {
            playersList = data['results'] as List<dynamic>;
          } else {
            throw Exception('Unexpected response format');
          }

          return playersList
              .map((json) => PlayerModel.fromJson(json as Map<String, dynamic>))
              .toList();
        },
      );

      if (response.isSuccess && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? 'Failed to fetch players',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  @override
  Future<PlayerModel> getPlayerById(String id) async {
    try {
      final response = await apiClient.get<PlayerModel>(
        '/api/v1/players/$id',
        parser: (data) {
          if (data is Map<String, dynamic>) {
            return PlayerModel.fromJson(data);
          }
          throw Exception('Unexpected response format');
        },
      );

      if (response.isSuccess && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? 'Failed to fetch player',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  @override
  Future<List<PlayerModel>> searchPlayers(String query) async {
    try {
      final response = await apiClient.get<List<PlayerModel>>(
        '/api/v1/players',
        queryParameters: {'search': query},
        parser: (data) {
          List<dynamic> playersList;
          
          if (data is List) {
            playersList = data;
          } else if (data is Map<String, dynamic> && data.containsKey('data')) {
            playersList = data['data'] as List<dynamic>;
          } else {
            throw Exception('Unexpected response format');
          }

          return playersList
              .map((json) => PlayerModel.fromJson(json as Map<String, dynamic>))
              .toList();
        },
      );

      if (response.isSuccess && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? 'Failed to search players',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException('Network error: ${e.toString()}');
    }
  }
}
