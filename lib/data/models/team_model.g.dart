// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamModel _$TeamModelFromJson(Map<String, dynamic> json) => TeamModel(
      id: json['id'] as String,
      name: json['name'] as String,
      abbreviation: json['abbreviation'] as String?,
      city: json['city'] as String?,
      leagueId: json['league_id'] as String?,
      leagueName: json['league_name'] as String?,
      conference: json['conference'] as String?,
      division: json['division'] as String?,
      logoUrl: json['logo_url'] as String?,
      stadiumName: json['stadium_name'] as String?,
      stadiumCapacity: (json['stadium_capacity'] as num?)?.toInt(),
      isActive: json['is_active'] as bool?,
      stats: json['stats'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$TeamModelToJson(TeamModel instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'name': instance.name,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('abbreviation', instance.abbreviation);
  writeNotNull('city', instance.city);
  writeNotNull('league_id', instance.leagueId);
  writeNotNull('league_name', instance.leagueName);
  writeNotNull('conference', instance.conference);
  writeNotNull('division', instance.division);
  writeNotNull('logo_url', instance.logoUrl);
  writeNotNull('stadium_name', instance.stadiumName);
  writeNotNull('stadium_capacity', instance.stadiumCapacity);
  writeNotNull('is_active', instance.isActive);
  writeNotNull('stats', instance.stats);
  return val;
}
