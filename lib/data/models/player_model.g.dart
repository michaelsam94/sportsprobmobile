// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayerModel _$PlayerModelFromJson(Map<String, dynamic> json) => PlayerModel(
      id: json['id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      position: json['position'] as String?,
      teamId: json['team_id'] as String?,
      teamName: json['team_name'] as String?,
      jerseyNumber: (json['jersey_number'] as num?)?.toInt(),
      dateOfBirth: json['date_of_birth'] == null
          ? null
          : DateTime.parse(json['date_of_birth'] as String),
      nationality: json['nationality'] as String?,
      height: (json['height'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
      stats: json['stats'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$PlayerModelToJson(PlayerModel instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'first_name': instance.firstName,
    'last_name': instance.lastName,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('position', instance.position);
  writeNotNull('team_id', instance.teamId);
  writeNotNull('team_name', instance.teamName);
  writeNotNull('jersey_number', instance.jerseyNumber);
  writeNotNull('date_of_birth', instance.dateOfBirth?.toIso8601String());
  writeNotNull('nationality', instance.nationality);
  writeNotNull('height', instance.height);
  writeNotNull('weight', instance.weight);
  writeNotNull('stats', instance.stats);
  return val;
}
