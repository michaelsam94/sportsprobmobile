// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchStatsModel _$MatchStatsModelFromJson(Map<String, dynamic> json) =>
    MatchStatsModel(
      id: json['id'] as String,
      matchId: json['match_id'] as String,
      teamId: json['team_id'] as String,
      isHomeTeam: json['is_home_team'] as bool,
      goals: (json['goals'] as num?)?.toInt(),
      assists: (json['assists'] as num?)?.toInt(),
      shots: (json['shots'] as num?)?.toInt(),
      shotsOnTarget: (json['shots_on_target'] as num?)?.toInt(),
      corners: (json['corners'] as num?)?.toInt(),
      fouls: (json['fouls'] as num?)?.toInt(),
      yellowCards: (json['yellow_cards'] as num?)?.toInt(),
      redCards: (json['red_cards'] as num?)?.toInt(),
      offsides: (json['offsides'] as num?)?.toInt(),
      possession: (json['possession'] as num?)?.toDouble(),
      additionalStats: json['additional_stats'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$MatchStatsModelToJson(MatchStatsModel instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'match_id': instance.matchId,
    'team_id': instance.teamId,
    'is_home_team': instance.isHomeTeam,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('goals', instance.goals);
  writeNotNull('assists', instance.assists);
  writeNotNull('shots', instance.shots);
  writeNotNull('shots_on_target', instance.shotsOnTarget);
  writeNotNull('corners', instance.corners);
  writeNotNull('fouls', instance.fouls);
  writeNotNull('yellow_cards', instance.yellowCards);
  writeNotNull('red_cards', instance.redCards);
  writeNotNull('offsides', instance.offsides);
  writeNotNull('possession', instance.possession);
  writeNotNull('additional_stats', instance.additionalStats);
  return val;
}
