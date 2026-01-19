// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_match_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoricalMatchModel _$HistoricalMatchModelFromJson(
        Map<String, dynamic> json) =>
    HistoricalMatchModel(
      id: json['id'] as String,
      homeTeamId: json['home_team_id'] as String,
      homeTeamName: json['home_team_name'] as String,
      awayTeamId: json['away_team_id'] as String,
      awayTeamName: json['away_team_name'] as String,
      leagueId: json['league_id'] as String,
      leagueName: json['league_name'] as String,
      matchDate: DateTime.parse(json['match_date'] as String),
      homeScore: (json['home_score'] as num?)?.toInt(),
      awayScore: (json['away_score'] as num?)?.toInt(),
      result: json['result'] as String?,
      season: (json['season'] as num).toInt(),
      week: (json['week'] as num?)?.toInt(),
      round: json['round'] as String?,
      aggregatedStats: json['aggregated_stats'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$HistoricalMatchModelToJson(
    HistoricalMatchModel instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'home_team_id': instance.homeTeamId,
    'home_team_name': instance.homeTeamName,
    'away_team_id': instance.awayTeamId,
    'away_team_name': instance.awayTeamName,
    'league_id': instance.leagueId,
    'league_name': instance.leagueName,
    'match_date': instance.matchDate.toIso8601String(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('home_score', instance.homeScore);
  writeNotNull('away_score', instance.awayScore);
  writeNotNull('result', instance.result);
  val['season'] = instance.season;
  writeNotNull('week', instance.week);
  writeNotNull('round', instance.round);
  writeNotNull('aggregated_stats', instance.aggregatedStats);
  return val;
}
