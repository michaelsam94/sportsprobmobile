/// Probability result entity - Match outcome probabilities
class ProbabilityResult {
  final String matchId;
  final double homeWinProbability;
  final double drawProbability;
  final double awayWinProbability;
  final double? homeExpectedGoals;
  final double? awayExpectedGoals;
  final Map<String, dynamic>? additionalProbabilities;
  final DateTime calculatedAt;

  const ProbabilityResult({
    required this.matchId,
    required this.homeWinProbability,
    required this.drawProbability,
    required this.awayWinProbability,
    this.homeExpectedGoals,
    this.awayExpectedGoals,
    this.additionalProbabilities,
    required this.calculatedAt,
  });

  /// Get the most likely outcome
  String get mostLikelyOutcome {
    if (homeWinProbability > drawProbability && homeWinProbability > awayWinProbability) {
      return 'home_win';
    } else if (awayWinProbability > drawProbability) {
      return 'away_win';
    } else {
      return 'draw';
    }
  }

  /// Get confidence level (0.0 to 1.0)
  double get confidence {
    final maxProb = [
      homeWinProbability,
      drawProbability,
      awayWinProbability,
    ].reduce((a, b) => a > b ? a : b);
    return maxProb;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProbabilityResult &&
          runtimeType == other.runtimeType &&
          matchId == other.matchId &&
          calculatedAt == other.calculatedAt;

  @override
  int get hashCode => Object.hash(matchId, calculatedAt);

  @override
  String toString() => 'ProbabilityResult(matchId: $matchId, homeWin: ${homeWinProbability.toStringAsFixed(2)})';
}

