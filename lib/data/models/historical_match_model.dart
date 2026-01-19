import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/historical_match.dart';

part 'historical_match_model.g.dart';

/// Historical match data model with JSON serialization
@JsonSerializable()
class HistoricalMatchModel extends HistoricalMatch {
  const HistoricalMatchModel({
    required super.id,
    required super.homeTeamId,
    required super.homeTeamName,
    required super.awayTeamId,
    required super.awayTeamName,
    required super.leagueId,
    required super.leagueName,
    required super.matchDate,
    super.homeScore,
    super.awayScore,
    super.result,
    required super.season,
    super.week,
    super.round,
    super.aggregatedStats,
  });

  /// Create HistoricalMatchModel from JSON
  factory HistoricalMatchModel.fromJson(Map<String, dynamic> json) =>
      _$HistoricalMatchModelFromJson(json);

  /// Convert HistoricalMatchModel to JSON
  Map<String, dynamic> toJson() => _$HistoricalMatchModelToJson(this);

  /// Convert HistoricalMatchModel to HistoricalMatch entity
  HistoricalMatch toEntity() {
    return HistoricalMatch(
      id: id,
      homeTeamId: homeTeamId,
      homeTeamName: homeTeamName,
      awayTeamId: awayTeamId,
      awayTeamName: awayTeamName,
      leagueId: leagueId,
      leagueName: leagueName,
      matchDate: matchDate,
      homeScore: homeScore,
      awayScore: awayScore,
      result: result,
      season: season,
      week: week,
      round: round,
      aggregatedStats: aggregatedStats,
    );
  }

  /// Create HistoricalMatchModel from HistoricalMatch entity
  factory HistoricalMatchModel.fromEntity(HistoricalMatch historicalMatch) {
    return HistoricalMatchModel(
      id: historicalMatch.id,
      homeTeamId: historicalMatch.homeTeamId,
      homeTeamName: historicalMatch.homeTeamName,
      awayTeamId: historicalMatch.awayTeamId,
      awayTeamName: historicalMatch.awayTeamName,
      leagueId: historicalMatch.leagueId,
      leagueName: historicalMatch.leagueName,
      matchDate: historicalMatch.matchDate,
      homeScore: historicalMatch.homeScore,
      awayScore: historicalMatch.awayScore,
      result: historicalMatch.result,
      season: historicalMatch.season,
      week: historicalMatch.week,
      round: historicalMatch.round,
      aggregatedStats: historicalMatch.aggregatedStats,
    );
  }
}

