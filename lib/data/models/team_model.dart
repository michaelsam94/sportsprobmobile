import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/team.dart';

part 'team_model.g.dart';

/// Team data model with JSON serialization
@JsonSerializable()
class TeamModel extends Team {
  const TeamModel({
    required super.id,
    required super.name,
    super.abbreviation,
    super.city,
    super.leagueId,
    super.leagueName,
    super.conference,
    super.division,
    super.logoUrl,
    super.stadiumName,
    super.stadiumCapacity,
    super.isActive,
    super.stats,
  });

  /// Create TeamModel from JSON
  factory TeamModel.fromJson(Map<String, dynamic> json) =>
      _$TeamModelFromJson(json);

  /// Convert TeamModel to JSON
  Map<String, dynamic> toJson() => _$TeamModelToJson(this);

  /// Convert TeamModel to Team entity
  Team toEntity() {
    return Team(
      id: id,
      name: name,
      abbreviation: abbreviation,
      city: city,
      leagueId: leagueId,
      leagueName: leagueName,
      conference: conference,
      division: division,
      logoUrl: logoUrl,
      stadiumName: stadiumName,
      stadiumCapacity: stadiumCapacity,
      isActive: isActive,
      stats: stats,
    );
  }

  /// Create TeamModel from Team entity
  factory TeamModel.fromEntity(Team team) {
    return TeamModel(
      id: team.id,
      name: team.name,
      abbreviation: team.abbreviation,
      city: team.city,
      leagueId: team.leagueId,
      leagueName: team.leagueName,
      conference: team.conference,
      division: team.division,
      logoUrl: team.logoUrl,
      stadiumName: team.stadiumName,
      stadiumCapacity: team.stadiumCapacity,
      isActive: team.isActive,
      stats: team.stats,
    );
  }
}

