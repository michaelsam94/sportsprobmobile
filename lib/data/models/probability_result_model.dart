import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/probability_result.dart';

part 'probability_result_model.g.dart';

/// Probability result data model with JSON serialization
@JsonSerializable()
class ProbabilityResultModel extends ProbabilityResult {
  const ProbabilityResultModel({
    required super.matchId,
    required super.homeWinProbability,
    required super.drawProbability,
    required super.awayWinProbability,
    super.homeExpectedGoals,
    super.awayExpectedGoals,
    super.additionalProbabilities,
    required super.calculatedAt,
  });

  /// Create ProbabilityResultModel from JSON
  factory ProbabilityResultModel.fromJson(Map<String, dynamic> json) =>
      _$ProbabilityResultModelFromJson(json);

  /// Convert ProbabilityResultModel to JSON
  Map<String, dynamic> toJson() => _$ProbabilityResultModelToJson(this);

  /// Convert ProbabilityResultModel to ProbabilityResult entity
  ProbabilityResult toEntity() {
    return ProbabilityResult(
      matchId: matchId,
      homeWinProbability: homeWinProbability,
      drawProbability: drawProbability,
      awayWinProbability: awayWinProbability,
      homeExpectedGoals: homeExpectedGoals,
      awayExpectedGoals: awayExpectedGoals,
      additionalProbabilities: additionalProbabilities,
      calculatedAt: calculatedAt,
    );
  }

  /// Create ProbabilityResultModel from ProbabilityResult entity
  factory ProbabilityResultModel.fromEntity(ProbabilityResult result) {
    return ProbabilityResultModel(
      matchId: result.matchId,
      homeWinProbability: result.homeWinProbability,
      drawProbability: result.drawProbability,
      awayWinProbability: result.awayWinProbability,
      homeExpectedGoals: result.homeExpectedGoals,
      awayExpectedGoals: result.awayExpectedGoals,
      additionalProbabilities: result.additionalProbabilities,
      calculatedAt: result.calculatedAt,
    );
  }
}

