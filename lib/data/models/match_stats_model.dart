import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/match_stats.dart';

part 'match_stats_model.g.dart';

/// Match statistics data model with JSON serialization
@JsonSerializable()
class MatchStatsModel extends MatchStats {
  const MatchStatsModel({
    required super.id,
    required super.matchId,
    required super.teamId,
    required super.isHomeTeam,
    super.goals,
    super.assists,
    super.shots,
    super.shotsOnTarget,
    super.corners,
    super.fouls,
    super.yellowCards,
    super.redCards,
    super.offsides,
    super.possession,
    super.additionalStats,
  });

  /// Create MatchStatsModel from JSON
  factory MatchStatsModel.fromJson(Map<String, dynamic> json) =>
      _$MatchStatsModelFromJson(json);

  /// Convert MatchStatsModel to JSON
  Map<String, dynamic> toJson() => _$MatchStatsModelToJson(this);

  /// Convert MatchStatsModel to MatchStats entity
  MatchStats toEntity() {
    return MatchStats(
      id: id,
      matchId: matchId,
      teamId: teamId,
      isHomeTeam: isHomeTeam,
      goals: goals,
      assists: assists,
      shots: shots,
      shotsOnTarget: shotsOnTarget,
      corners: corners,
      fouls: fouls,
      yellowCards: yellowCards,
      redCards: redCards,
      offsides: offsides,
      possession: possession,
      additionalStats: additionalStats,
    );
  }

  /// Create MatchStatsModel from MatchStats entity
  factory MatchStatsModel.fromEntity(MatchStats stats) {
    return MatchStatsModel(
      id: stats.id,
      matchId: stats.matchId,
      teamId: stats.teamId,
      isHomeTeam: stats.isHomeTeam,
      goals: stats.goals,
      assists: stats.assists,
      shots: stats.shots,
      shotsOnTarget: stats.shotsOnTarget,
      corners: stats.corners,
      fouls: stats.fouls,
      yellowCards: stats.yellowCards,
      redCards: stats.redCards,
      offsides: stats.offsides,
      possession: stats.possession,
      additionalStats: stats.additionalStats,
    );
  }
}

