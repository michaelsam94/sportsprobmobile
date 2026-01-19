import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/league.dart';

part 'league_model.g.dart';

/// League data model with JSON serialization
@JsonSerializable()
class LeagueModel extends League {
  const LeagueModel({
    required super.id,
    required super.name,
    super.abbreviation,
    required super.sport,
    super.country,
    super.logoUrl,
    super.season,
    super.isActive,
    super.createdAt,
    super.updatedAt,
  });

  /// Create LeagueModel from JSON
  factory LeagueModel.fromJson(Map<String, dynamic> json) =>
      _$LeagueModelFromJson(json);

  /// Convert LeagueModel to JSON
  Map<String, dynamic> toJson() => _$LeagueModelToJson(this);

  /// Convert LeagueModel to League entity
  League toEntity() {
    return League(
      id: id,
      name: name,
      abbreviation: abbreviation,
      sport: sport,
      country: country,
      logoUrl: logoUrl,
      season: season,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Create LeagueModel from League entity
  factory LeagueModel.fromEntity(League league) {
    return LeagueModel(
      id: league.id,
      name: league.name,
      abbreviation: league.abbreviation,
      sport: league.sport,
      country: league.country,
      logoUrl: league.logoUrl,
      season: league.season,
      isActive: league.isActive,
      createdAt: league.createdAt,
      updatedAt: league.updatedAt,
    );
  }
}

