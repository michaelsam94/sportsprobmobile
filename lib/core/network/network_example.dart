import '../../data/datasources/remote/api_client.dart';
import '../../data/models/player_model.dart';

/// Example usage of ApiClient
/// 
/// This file demonstrates how to use the ApiClient for making API requests
class NetworkExample {
  final ApiClient apiClient;

  NetworkExample(this.apiClient);

  /// Example: GET request to fetch players
  /// 
  /// This demonstrates:
  /// - Making a GET request with query parameters
  /// - Parsing the response
  /// - Handling success and error cases
  Future<void> exampleGetPlayers() async {
    try {
      final response = await apiClient.get<List<PlayerModel>>(
        '/api/v1/players',
        queryParameters: {
          'team_id': '123',
          'season': 2024,
        },
        parser: (data) {
          // Handle different response formats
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
        final players = response.data!;
        print('Successfully fetched ${players.length} players');
        // Use players here
      } else {
        print('Error: ${response.message}');
        // Handle error
      }
    } catch (e) {
      print('Exception: $e');
      // Handle exception
    }
  }

  /// Example: GET request to fetch a single player
  Future<void> exampleGetPlayerById(String playerId) async {
    final response = await apiClient.get<PlayerModel>(
      '/api/v1/players/$playerId',
      parser: (data) {
        if (data is Map<String, dynamic>) {
          return PlayerModel.fromJson(data);
        }
        throw Exception('Unexpected response format');
      },
    );

    if (response.isSuccess && response.data != null) {
      final player = response.data!;
      print('Player: ${player.fullName}');
    } else {
      print('Error: ${response.message}');
    }
  }

  /// Example: POST request to create a player
  Future<void> exampleCreatePlayer(Map<String, dynamic> playerData) async {
    final response = await apiClient.post<PlayerModel>(
      '/api/v1/players',
      data: playerData,
      parser: (data) {
        if (data is Map<String, dynamic>) {
          return PlayerModel.fromJson(data);
        }
        throw Exception('Unexpected response format');
      },
    );

    if (response.isSuccess && response.data != null) {
      final player = response.data!;
      print('Created player: ${player.fullName}');
    } else {
      print('Error: ${response.message}');
      if (response.errors != null) {
        print('Validation errors: ${response.errors}');
      }
    }
  }

  /// Example: Setting API key
  void exampleSetApiKey() {
    apiClient.setApiKey('your-api-key-here');
  }

  /// Example: Setting auth token
  void exampleSetAuthToken() {
    apiClient.setAuthToken('your-auth-token-here');
  }

  /// Example: Clearing authentication
  void exampleClearAuth() {
    apiClient.clearAuth();
  }
}

