// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchModel _$MatchModelFromJson(Map<String, dynamic> json) => MatchModel(
      id: json['id'] as String,
      homeTeamId: json['home_team_id'] as String,
      homeTeamName: json['home_team_name'] as String,
      awayTeamId: json['away_team_id'] as String,
      awayTeamName: json['away_team_name'] as String,
      scheduledTime: DateTime.parse(json['scheduled_time'] as String),
      status: json['status'] as String?,
      leagueId: json['league_id'] as String?,
      leagueName: json['league_name'] as String?,
      homeScore: (json['home_score'] as num?)?.toInt(),
      awayScore: (json['away_score'] as num?)?.toInt(),
      venue: json['venue'] as String?,
      season: (json['season'] as num?)?.toInt(),
      week: (json['week'] as num?)?.toInt(),
      round: json['round'] as String?,
      matchType: json['match_type'] as String?,
      isPlayoff: json['is_playoff'] as bool?,
      weatherCondition: json['weather_condition'] as String?,
      temperature: (json['temperature'] as num?)?.toDouble(),
      humidity: (json['humidity'] as num?)?.toDouble(),
      windSpeed: (json['wind_speed'] as num?)?.toDouble(),
      homeTeamOdds: (json['home_team_odds'] as num?)?.toDouble(),
      awayTeamOdds: (json['away_team_odds'] as num?)?.toDouble(),
      drawOdds: (json['draw_odds'] as num?)?.toDouble(),
      stats: json['stats'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$MatchModelToJson(MatchModel instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'home_team_id': instance.homeTeamId,
    'home_team_name': instance.homeTeamName,
    'away_team_id': instance.awayTeamId,
    'away_team_name': instance.awayTeamName,
    'scheduled_time': instance.scheduledTime.toIso8601String(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('status', instance.status);
  writeNotNull('league_id', instance.leagueId);
  writeNotNull('league_name', instance.leagueName);
  writeNotNull('home_score', instance.homeScore);
  writeNotNull('away_score', instance.awayScore);
  writeNotNull('venue', instance.venue);
  writeNotNull('season', instance.season);
  writeNotNull('week', instance.week);
  writeNotNull('round', instance.round);
  writeNotNull('match_type', instance.matchType);
  writeNotNull('is_playoff', instance.isPlayoff);
  writeNotNull('weather_condition', instance.weatherCondition);
  writeNotNull('temperature', instance.temperature);
  writeNotNull('humidity', instance.humidity);
  writeNotNull('wind_speed', instance.windSpeed);
  writeNotNull('home_team_odds', instance.homeTeamOdds);
  writeNotNull('away_team_odds', instance.awayTeamOdds);
  writeNotNull('draw_odds', instance.drawOdds);
  writeNotNull('stats', instance.stats);
  return val;
}
