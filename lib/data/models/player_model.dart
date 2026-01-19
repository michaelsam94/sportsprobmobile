import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/player.dart';

part 'player_model.g.dart';

/// Player data model - JSON serializable
@JsonSerializable()
class PlayerModel extends Player {
  const PlayerModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    super.position,
    super.teamId,
    super.teamName,
    super.jerseyNumber,
    super.dateOfBirth,
    super.nationality,
    super.height,
    super.weight,
    super.stats,
  });

  /// Create PlayerModel from JSON
  factory PlayerModel.fromJson(Map<String, dynamic> json) =>
      _$PlayerModelFromJson(json);

  /// Convert PlayerModel to JSON
  Map<String, dynamic> toJson() => _$PlayerModelToJson(this);

  /// Convert PlayerModel to Player entity
  Player toEntity() {
    return Player(
      id: id,
      firstName: firstName,
      lastName: lastName,
      position: position,
      teamId: teamId,
      teamName: teamName,
      jerseyNumber: jerseyNumber,
      dateOfBirth: dateOfBirth,
      nationality: nationality,
      height: height,
      weight: weight,
      stats: stats,
    );
  }

  /// Create PlayerModel from Player entity
  factory PlayerModel.fromEntity(Player player) {
    return PlayerModel(
      id: player.id,
      firstName: player.firstName,
      lastName: player.lastName,
      position: player.position,
      teamId: player.teamId,
      teamName: player.teamName,
      jerseyNumber: player.jerseyNumber,
      dateOfBirth: player.dateOfBirth,
      nationality: player.nationality,
      height: player.height,
      weight: player.weight,
      stats: player.stats,
    );
  }
}

