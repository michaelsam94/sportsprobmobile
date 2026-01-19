import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/match.dart';

part 'match_model.g.dart';

/// Match data model with JSON serialization
@JsonSerializable()
class MatchModel extends Match {
  const MatchModel({
    required super.id,
    required super.homeTeamId,
    required super.homeTeamName,
    required super.awayTeamId,
    required super.awayTeamName,
    required super.scheduledTime,
    super.status,
    super.leagueId,
    super.leagueName,
    super.homeScore,
    super.awayScore,
    super.venue,
    super.season,
    super.week,
    super.round,
    super.matchType,
    super.isPlayoff,
    super.weatherCondition,
    super.temperature,
    super.humidity,
    super.windSpeed,
    super.homeTeamOdds,
    super.awayTeamOdds,
    super.drawOdds,
    super.stats,
  });

  /// Create MatchModel from JSON
  /// Handles both integer and string IDs, and maps match_date to scheduled_time
  factory MatchModel.fromJson(Map<String, dynamic> json) {
    // Convert integer IDs to strings
    final id = json['id']?.toString() ?? '';
    final homeTeamId = json['home_team_id']?.toString() ?? '';
    final awayTeamId = json['away_team_id']?.toString() ?? '';
    
    // Map match_date to scheduled_time if match_date exists
    final scheduledTimeStr = json['scheduled_time'] ?? json['match_date'];
    final scheduledTime = scheduledTimeStr != null 
        ? DateTime.parse(scheduledTimeStr.toString())
        : DateTime.now();
    
    // Handle missing team names (use "Unknown" or team ID as fallback)
    final homeTeamName = json['home_team_name'] ?? 'Team $homeTeamId';
    final awayTeamName = json['away_team_name'] ?? 'Team $awayTeamId';
    
    // Map league to league_name if league_name doesn't exist
    final leagueName = json['league_name'] ?? json['league'];
    
    // Map league_id (may not exist in response)
    final leagueId = json['league_id']?.toString();
    
    return MatchModel(
      id: id,
      homeTeamId: homeTeamId,
      homeTeamName: homeTeamName.toString(),
      awayTeamId: awayTeamId,
      awayTeamName: awayTeamName.toString(),
      scheduledTime: scheduledTime,
      status: json['status']?.toString(),
      leagueId: leagueId,
      leagueName: leagueName?.toString(),
      homeScore: json['home_score'] is int ? json['home_score'] as int? : (json['home_score'] as num?)?.toInt(),
      awayScore: json['away_score'] is int ? json['away_score'] as int? : (json['away_score'] as num?)?.toInt(),
      venue: json['venue']?.toString(),
      season: json['season'] is int ? json['season'] as int? : (json['season'] as num?)?.toInt(),
      week: json['week'] is int ? json['week'] as int? : (json['week'] as num?)?.toInt(),
      round: json['round']?.toString(),
      matchType: json['match_type']?.toString(),
      isPlayoff: json['is_playoff'] as bool?,
      weatherCondition: json['weather_condition']?.toString(),
      temperature: json['temperature'] is double ? json['temperature'] as double? : (json['temperature'] as num?)?.toDouble(),
      humidity: json['humidity'] is double ? json['humidity'] as double? : (json['humidity'] as num?)?.toDouble(),
      windSpeed: json['wind_speed'] is double ? json['wind_speed'] as double? : (json['wind_speed'] as num?)?.toDouble(),
      homeTeamOdds: json['home_team_odds'] is double ? json['home_team_odds'] as double? : (json['home_team_odds'] as num?)?.toDouble(),
      awayTeamOdds: json['away_team_odds'] is double ? json['away_team_odds'] as double? : (json['away_team_odds'] as num?)?.toDouble(),
      drawOdds: json['draw_odds'] is double ? json['draw_odds'] as double? : (json['draw_odds'] as num?)?.toDouble(),
      stats: json['stats'] as Map<String, dynamic>?,
    );
  }

  /// Convert MatchModel to JSON
  Map<String, dynamic> toJson() => _$MatchModelToJson(this);

  /// Convert MatchModel to Match entity
  Match toEntity() {
    return Match(
      id: id,
      homeTeamId: homeTeamId,
      homeTeamName: homeTeamName,
      awayTeamId: awayTeamId,
      awayTeamName: awayTeamName,
      scheduledTime: scheduledTime,
      status: status,
      leagueId: leagueId,
      leagueName: leagueName,
      homeScore: homeScore,
      awayScore: awayScore,
      venue: venue,
      season: season,
      week: week,
      round: round,
      matchType: matchType,
      isPlayoff: isPlayoff,
      weatherCondition: weatherCondition,
      temperature: temperature,
      humidity: humidity,
      windSpeed: windSpeed,
      homeTeamOdds: homeTeamOdds,
      awayTeamOdds: awayTeamOdds,
      drawOdds: drawOdds,
      stats: stats,
    );
  }

  /// Create MatchModel from Match entity
  factory MatchModel.fromEntity(Match match) {
    return MatchModel(
      id: match.id,
      homeTeamId: match.homeTeamId,
      homeTeamName: match.homeTeamName,
      awayTeamId: match.awayTeamId,
      awayTeamName: match.awayTeamName,
      scheduledTime: match.scheduledTime,
      status: match.status,
      leagueId: match.leagueId,
      leagueName: match.leagueName,
      homeScore: match.homeScore,
      awayScore: match.awayScore,
      venue: match.venue,
      season: match.season,
      week: match.week,
      round: match.round,
      matchType: match.matchType,
      isPlayoff: match.isPlayoff,
      weatherCondition: match.weatherCondition,
      temperature: match.temperature,
      humidity: match.humidity,
      windSpeed: match.windSpeed,
      homeTeamOdds: match.homeTeamOdds,
      awayTeamOdds: match.awayTeamOdds,
      drawOdds: match.drawOdds,
      stats: match.stats,
    );
  }
}

