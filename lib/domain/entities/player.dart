/// Player entity - Pure Dart class representing a player
class Player {
  final String id;
  final String firstName;
  final String lastName;
  final String? position;
  final String? teamId;
  final String? teamName;
  final int? jerseyNumber;
  final DateTime? dateOfBirth;
  final String? nationality;
  final double? height;
  final double? weight;
  final Map<String, dynamic>? stats;

  const Player({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.position,
    this.teamId,
    this.teamName,
    this.jerseyNumber,
    this.dateOfBirth,
    this.nationality,
    this.height,
    this.weight,
    this.stats,
  });

  String get fullName => '$firstName $lastName';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Player &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Player(id: $id, name: $fullName)';
}

