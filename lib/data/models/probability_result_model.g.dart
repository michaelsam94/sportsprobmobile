// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'probability_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProbabilityResultModel _$ProbabilityResultModelFromJson(
        Map<String, dynamic> json) =>
    ProbabilityResultModel(
      matchId: json['match_id'] as String,
      homeWinProbability: (json['home_win_probability'] as num).toDouble(),
      drawProbability: (json['draw_probability'] as num).toDouble(),
      awayWinProbability: (json['away_win_probability'] as num).toDouble(),
      homeExpectedGoals: (json['home_expected_goals'] as num?)?.toDouble(),
      awayExpectedGoals: (json['away_expected_goals'] as num?)?.toDouble(),
      additionalProbabilities:
          json['additional_probabilities'] as Map<String, dynamic>?,
      calculatedAt: DateTime.parse(json['calculated_at'] as String),
    );

Map<String, dynamic> _$ProbabilityResultModelToJson(
    ProbabilityResultModel instance) {
  final val = <String, dynamic>{
    'match_id': instance.matchId,
    'home_win_probability': instance.homeWinProbability,
    'draw_probability': instance.drawProbability,
    'away_win_probability': instance.awayWinProbability,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('home_expected_goals', instance.homeExpectedGoals);
  writeNotNull('away_expected_goals', instance.awayExpectedGoals);
  writeNotNull('additional_probabilities', instance.additionalProbabilities);
  val['calculated_at'] = instance.calculatedAt.toIso8601String();
  return val;
}
