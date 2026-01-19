/// Example usage of data models
/// 
/// This file demonstrates how to use the data models for JSON serialization
/// and mapping between domain and data layers.

import 'league_model.dart';
import 'team_model.dart';
import 'match_model.dart';
import 'match_stats_model.dart';
import 'historical_match_model.dart';
import 'probability_result_model.dart';
import '../../domain/entities/league.dart';
import '../../domain/entities/team.dart';
import '../../domain/entities/match.dart';

class ModelsExample {
  /// Example: Parse League from JSON
  static League parseLeagueFromJson(Map<String, dynamic> json) {
    final model = LeagueModel.fromJson(json);
    return model.toEntity();
  }

  /// Example: Parse list of Teams from JSON
  static List<Team> parseTeamsFromJson(List<dynamic> jsonList) {
    return jsonList
        .map((json) => TeamModel.fromJson(json as Map<String, dynamic>))
        .map((model) => model.toEntity())
        .toList();
  }

  /// Example: Parse Match with nested data
  static Match parseMatchFromJson(Map<String, dynamic> json) {
    final model = MatchModel.fromJson(json);
    return model.toEntity();
  }

  /// Example: Convert entity to JSON
  static Map<String, dynamic> leagueToJson(League league) {
    final model = LeagueModel.fromEntity(league);
    return model.toJson();
  }

  /// Example: Parse API response with normalized format
  static List<Match> parseMatchesFromApiResponse(Map<String, dynamic> response) {
    // Handle different response formats
    List<dynamic> matchesData;
    
    if (response.containsKey('data')) {
      matchesData = response['data'] as List<dynamic>;
    } else if (response.containsKey('results')) {
      matchesData = response['results'] as List<dynamic>;
    } else if (response is List) {
      matchesData = response;
    } else {
      return [];
    }

    return matchesData
        .map((json) => MatchModel.fromJson(json as Map<String, dynamic>))
        .map((model) => model.toEntity())
        .toList();
  }

  /// Example: Parse MatchStats from JSON
  static MatchStatsModel parseMatchStatsFromJson(Map<String, dynamic> json) {
    return MatchStatsModel.fromJson(json);
  }

  /// Example: Parse HistoricalMatch from JSON
  static HistoricalMatch parseHistoricalMatchFromJson(Map<String, dynamic> json) {
    final model = HistoricalMatchModel.fromJson(json);
    return model.toEntity();
  }

  /// Example: Parse ProbabilityResult from JSON
  static ProbabilityResultModel parseProbabilityResultFromJson(
    Map<String, dynamic> json,
  ) {
    return ProbabilityResultModel.fromJson(json);
  }

  /// Example: Complete flow - API to Entity
  static Future<List<Match>> fetchMatchesFromApi() async {
    // Simulated API response
    final apiResponse = {
      'data': [
        {
          'id': '1',
          'home_team_id': 'team1',
          'home_team_name': 'Team A',
          'away_team_id': 'team2',
          'away_team_name': 'Team B',
          'scheduled_time': '2024-01-20T15:00:00Z',
          'status': 'scheduled',
          'league_id': 'league1',
          'league_name': 'Premier League',
        },
      ],
    };

    return parseMatchesFromApiResponse(apiResponse);
  }
}

