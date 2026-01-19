/// Match statistics entity
class MatchStats {
  final String id;
  final String matchId;
  final String teamId;
  final bool isHomeTeam;
  
  // General stats
  final int? goals;
  final int? assists;
  final int? shots;
  final int? shotsOnTarget;
  final int? corners;
  final int? fouls;
  final int? yellowCards;
  final int? redCards;
  final int? offsides;
  final double? possession;
  
  // Sport-specific stats (stored as map for flexibility)
  final Map<String, dynamic>? additionalStats;

  const MatchStats({
    required this.id,
    required this.matchId,
    required this.teamId,
    required this.isHomeTeam,
    this.goals,
    this.assists,
    this.shots,
    this.shotsOnTarget,
    this.corners,
    this.fouls,
    this.yellowCards,
    this.redCards,
    this.offsides,
    this.possession,
    this.additionalStats,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchStats &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'MatchStats(id: $id, matchId: $matchId, teamId: $teamId)';
}

