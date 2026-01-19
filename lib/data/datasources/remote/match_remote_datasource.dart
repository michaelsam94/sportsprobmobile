import '../../../domain/entities/match.dart';
import '../../../domain/entities/historical_match.dart';
import '../../models/match_model.dart';
import '../../models/historical_match_model.dart';
import 'api_client.dart';

/// Remote data source for matches
abstract class MatchRemoteDataSource {
  Future<List<Match>> getLiveMatches();
  Future<List<Match>> getUpcomingMatches({String? leagueId, int? limit});
  Future<List<Match>> getFinishedMatches({String? leagueId, int? limit});
  Future<Match> getMatchById(String matchId);
  Future<List<HistoricalMatch>> getHistoricalMatches({
    String? teamId,
    String? leagueId,
    int? season,
    int page = 0,
    int pageSize = 20,
  });
  Future<List<HistoricalMatch>> getTeamHistory(String teamId, {int? limit});
  Future<List<HistoricalMatch>> getHeadToHead(String team1Id, String team2Id);
  Future<Map<String, dynamic>> getMatchAnalytics(String matchId);
  
  // Gemini AI Analysis Methods
  Future<Map<String, dynamic>> analyzeMatch({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  });
  
  Future<Map<String, dynamic>> getTeamStatistics({
    required String teamName,
    String? sport,
    String? league,
  });
  
  Future<Map<String, dynamic>> analyzeMatchWithContext(Map<String, dynamic> matchData);
}

class MatchRemoteDataSourceImpl implements MatchRemoteDataSource {
  final ApiClient apiClient;

  MatchRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<Match>> getLiveMatches() async {
    final response = await apiClient.get<List<dynamic>>(
      '/api/v1/matches/live',
      parser: (data) {
        if (data is List) {
          return data.map((json) => MatchModel.fromJson(json as Map<String, dynamic>)).toList();
        }
        return [];
      },
    );

    if (response.isSuccess && response.data != null) {
      final models = response.data as List<MatchModel>;
      return models.map((model) => model.toEntity()).toList();
    }
    throw Exception(response.message ?? 'Failed to fetch live matches');
  }

  @override
  Future<List<Match>> getUpcomingMatches({String? leagueId, int? limit}) async {
    final queryParams = <String, dynamic>{};
    if (leagueId != null) queryParams['league_id'] = leagueId;
    if (limit != null) queryParams['limit'] = limit;

    final response = await apiClient.get<List<dynamic>>(
      '/api/v1/matches/upcoming',
      queryParameters: queryParams,
      parser: (data) {
        if (data is List) {
          return data.map((json) => MatchModel.fromJson(json as Map<String, dynamic>)).toList();
        }
        return [];
      },
    );

    if (response.isSuccess && response.data != null) {
      final models = response.data as List<MatchModel>;
      return models.map((model) => model.toEntity()).toList();
    }
    throw Exception(response.message ?? 'Failed to fetch upcoming matches');
  }

  @override
  Future<List<Match>> getFinishedMatches({String? leagueId, int? limit}) async {
    final queryParams = <String, dynamic>{};
    if (leagueId != null) queryParams['league_id'] = leagueId;
    if (limit != null) queryParams['limit'] = limit;

    final response = await apiClient.get<List<dynamic>>(
      '/api/v1/matches/finished',
      queryParameters: queryParams,
      parser: (data) {
        if (data is List) {
          return data.map((json) => MatchModel.fromJson(json as Map<String, dynamic>)).toList();
        }
        return [];
      },
    );

    if (response.isSuccess && response.data != null) {
      final models = response.data as List<MatchModel>;
      return models.map((model) => model.toEntity()).toList();
    }
    throw Exception(response.message ?? 'Failed to fetch finished matches');
  }

  @override
  Future<Match> getMatchById(String matchId) async {
    final response = await apiClient.get<MatchModel>(
      '/api/v1/matches/$matchId',
      parser: (data) => MatchModel.fromJson(data as Map<String, dynamic>),
    );

    if (response.isSuccess && response.data != null) {
      final model = response.data as MatchModel;
      return model.toEntity();
    }
    throw Exception(response.message ?? 'Failed to fetch match');
  }

  @override
  Future<List<HistoricalMatch>> getHistoricalMatches({
    String? teamId,
    String? leagueId,
    int? season,
    int page = 0,
    int pageSize = 20,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'page_size': pageSize,
    };
    if (teamId != null) queryParams['team_id'] = teamId;
    if (leagueId != null) queryParams['league_id'] = leagueId;
    if (season != null) queryParams['season'] = season;

    final response = await apiClient.get<List<dynamic>>(
      '/api/v1/matches/historical',
      queryParameters: queryParams,
      parser: (data) {
        if (data is List) {
          return data.map((json) => HistoricalMatchModel.fromJson(json as Map<String, dynamic>)).toList();
        }
        return <HistoricalMatchModel>[];
      },
    );

    if (response.isSuccess && response.data != null) {
      final models = response.data as List<HistoricalMatchModel>;
      return models.map((model) => model.toEntity()).toList();
    }
    throw Exception(response.message ?? 'Failed to fetch historical matches');
  }

  @override
  Future<List<HistoricalMatch>> getTeamHistory(String teamId, {int? limit}) async {
    final queryParams = <String, dynamic>{};
    if (limit != null) queryParams['limit'] = limit;

    final response = await apiClient.get<List<dynamic>>(
      '/api/v1/matches/team/$teamId/history',
      queryParameters: queryParams,
      parser: (data) {
        if (data is List) {
          return data.map((json) => HistoricalMatchModel.fromJson(json as Map<String, dynamic>)).toList();
        }
        return <HistoricalMatchModel>[];
      },
    );

    if (response.isSuccess && response.data != null) {
      final models = response.data as List<HistoricalMatchModel>;
      return models.map((model) => model.toEntity()).toList();
    }
    throw Exception(response.message ?? 'Failed to fetch team history');
  }

  @override
  Future<List<HistoricalMatch>> getHeadToHead(String team1Id, String team2Id) async {
    final response = await apiClient.get<List<dynamic>>(
      '/api/v1/matches/h2h/$team1Id/$team2Id',
      parser: (data) {
        if (data is List) {
          return data.map((json) => HistoricalMatchModel.fromJson(json as Map<String, dynamic>)).toList();
        }
        return <HistoricalMatchModel>[];
      },
    );

    if (response.isSuccess && response.data != null) {
      final models = response.data as List<HistoricalMatchModel>;
      return models.map((model) => model.toEntity()).toList();
    }
    throw Exception(response.message ?? 'Failed to fetch head-to-head matches');
  }

  @override
  Future<Map<String, dynamic>> getMatchAnalytics(String matchId) async {
    final response = await apiClient.get<Map<String, dynamic>>(
      '/api/v1/matches/$matchId/analytics',
      parser: (data) => data as Map<String, dynamic>,
    );

    if (response.isSuccess && response.data != null) {
      return response.data!;
    }
    throw Exception(response.message ?? 'Failed to fetch match analytics');
  }

  @override
  Future<Map<String, dynamic>> analyzeMatch({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  }) async {
    final queryParams = <String, dynamic>{
      'home_team': homeTeam,
      'away_team': awayTeam,
    };
    if (sport != null) queryParams['sport'] = sport;
    if (league != null) queryParams['league'] = league;
    if (matchDate != null) queryParams['match_date'] = matchDate;

    final response = await apiClient.post<Map<String, dynamic>>(
      '/api/v1/sofascore/analyze-match',
      queryParameters: queryParams,
      parser: (data) => data as Map<String, dynamic>,
    );

    if (response.isSuccess && response.data != null) {
      return response.data!;
    }
    throw Exception(response.message ?? 'Failed to analyze match');
  }

  @override
  Future<Map<String, dynamic>> getTeamStatistics({
    required String teamName,
    String? sport,
    String? league,
  }) async {
    final queryParams = <String, dynamic>{
      'team_name': teamName,
    };
    if (sport != null) queryParams['sport'] = sport;
    if (league != null) queryParams['league'] = league;

    final response = await apiClient.get<Map<String, dynamic>>(
      '/api/v1/sofascore/team-statistics',
      queryParameters: queryParams,
      parser: (data) => data as Map<String, dynamic>,
    );

    if (response.isSuccess && response.data != null) {
      return response.data!;
    }
    throw Exception(response.message ?? 'Failed to get team statistics');
  }

  @override
  Future<Map<String, dynamic>> analyzeMatchWithContext(Map<String, dynamic> matchData) async {
    final response = await apiClient.post<Map<String, dynamic>>(
      '/api/v1/sofascore/analyze-match-with-context',
      data: matchData,
      parser: (data) => data as Map<String, dynamic>,
    );

    if (response.isSuccess && response.data != null) {
      return response.data!;
    }
    throw Exception(response.message ?? 'Failed to analyze match with context');
  }
}

