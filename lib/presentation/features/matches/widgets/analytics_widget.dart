import 'package:flutter/material.dart';

/// Widget to display comprehensive Gemini AI match analytics
class AnalyticsWidget extends StatelessWidget {
  final Map<String, dynamic> analytics;

  const AnalyticsWidget({
    super.key,
    required this.analytics,
  });

  @override
  Widget build(BuildContext context) {
    // Debug: Print analytics keys to help troubleshoot
    debugPrint('AnalyticsWidget - Available keys: ${analytics.keys.toList()}');
    debugPrint('AnalyticsWidget - Analytics is empty: ${analytics.isEmpty}');
    debugPrint('AnalyticsWidget - Analytics length: ${analytics.length}');
    if (analytics.isNotEmpty) {
      debugPrint('AnalyticsWidget - First entry: ${analytics.entries.first.key} = ${analytics.entries.first.value}');
    }
    
    // If analytics is empty, show a message
    if (analytics.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, size: 48, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 16),
              Text(
                'No analytics data available',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'The response was empty or could not be parsed.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header - Always visible
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.primary, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Gemini AI Analysis',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ),
                // Debug indicator
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${analytics.length} fields',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Match Info Header
          if (analytics['match_info'] != null)
            _buildMatchInfoCard(context, analytics['match_info'] as Map<String, dynamic>),
          
          if (analytics['match_info'] != null) const SizedBox(height: 16),
          
          // Predictions Section (Most Important)
          if (analytics['predictions'] != null)
            _buildPredictionsCard(context, analytics['predictions'] as Map<String, dynamic>),
          
          if (analytics['predictions'] != null) const SizedBox(height: 16),
          
          // Team Performance
          if (analytics['team_performance'] != null)
            _buildTeamPerformanceCard(context, analytics['team_performance'] as Map<String, dynamic>),
          
          if (analytics['team_performance'] != null) const SizedBox(height: 16),
          
          // Key Statistics
          if (analytics['key_statistics'] != null)
            _buildKeyStatisticsCard(context, analytics['key_statistics'] as Map<String, dynamic>),
          
          if (analytics['key_statistics'] != null) const SizedBox(height: 16),
          
          // Advanced Metrics
          if (analytics['advanced_metrics'] != null)
            _buildAdvancedMetricsCard(context, analytics['advanced_metrics'] as Map<String, dynamic>),
          
          if (analytics['advanced_metrics'] != null) const SizedBox(height: 16),
          
          // Tactical Analysis
          if (analytics['tactical_analysis'] != null)
            _buildTacticalAnalysisCard(context, analytics['tactical_analysis'] as Map<String, dynamic>),
          
          if (analytics['tactical_analysis'] != null) const SizedBox(height: 16),
          
          // Head to Head
          if (analytics['head_to_head'] != null)
            _buildHeadToHeadCard(context, analytics['head_to_head'] as Map<String, dynamic>),
          
          if (analytics['head_to_head'] != null) const SizedBox(height: 16),
          
          // Risk Factors
          if (analytics['risk_factors'] != null)
            _buildRiskFactorsCard(context, analytics['risk_factors'] as Map<String, dynamic>),
          
          if (analytics['risk_factors'] != null) const SizedBox(height: 16),
          
          // Analysis Summary
          if (analytics['analysis_summary'] != null)
            _buildSummaryCard(context, analytics['analysis_summary'] as String),
          
          if (analytics['analysis_summary'] != null) const SizedBox(height: 16),
          
          // Display any remaining data (fallback for any data not in specific sections)
          // This ensures ALL fields from the response are displayed
          if (analytics.entries.any((entry) => !['match_info', 'predictions', 'team_performance', 
                                   'key_statistics', 'advanced_metrics', 'tactical_analysis',
                                   'head_to_head', 'risk_factors', 'analysis_summary', 'generated_at', 'source'].contains(entry.key))) ...[
            const SizedBox(height: 16),
            Text(
              'Additional Analysis Data',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...analytics.entries
                .where((entry) => !['match_info', 'predictions', 'team_performance', 
                                     'key_statistics', 'advanced_metrics', 'tactical_analysis',
                                     'head_to_head', 'risk_factors', 'analysis_summary', 'generated_at', 'source'].contains(entry.key))
                .map((entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildGenericCard(context, entry.key, entry.value),
                    )),
          ],
        ],
      ),
    );
  }

  Widget _buildMatchInfoCard(BuildContext context, Map<String, dynamic> matchInfo) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Match Information',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Home Team', matchInfo['home_team']?.toString() ?? 'N/A'),
            _buildInfoRow('Away Team', matchInfo['away_team']?.toString() ?? 'N/A'),
            if (matchInfo['league'] != null)
              _buildInfoRow('League', matchInfo['league'].toString()),
            if (matchInfo['sport'] != null)
              _buildInfoRow('Sport', matchInfo['sport'].toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildPredictionsCard(BuildContext context, Map<String, dynamic> predictions) {
    final probabilities = predictions['probabilities'] as Map<String, dynamic>?;
    final expectedGoals = predictions['expected_goals'] as Map<String, dynamic>?;
    
    return Card(
      elevation: 3,
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Predictions',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (probabilities != null) ...[
              _buildProbabilityBar(context, 'Home Win', probabilities['home_win'] as num? ?? 0),
              const SizedBox(height: 8),
              _buildProbabilityBar(context, 'Draw', probabilities['draw'] as num? ?? 0),
              const SizedBox(height: 8),
              _buildProbabilityBar(context, 'Away Win', probabilities['away_win'] as num? ?? 0),
              const SizedBox(height: 16),
            ],
            if (expectedGoals != null) ...[
              const Divider(),
              const SizedBox(height: 8),
              _buildInfoRow('Expected Goals (Home)', expectedGoals['home']?.toString() ?? 'N/A'),
              _buildInfoRow('Expected Goals (Away)', expectedGoals['away']?.toString() ?? 'N/A'),
            ],
            if (predictions['likely_scorelines'] != null) ...[
              const Divider(),
              const SizedBox(height: 8),
              Text(
                'Likely Scorelines:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...((predictions['likely_scorelines'] as List?)?.take(5).map((scoreline) {
                final score = scoreline['score']?.toString() ?? 'N/A';
                final prob = scoreline['probability'] as num? ?? 0;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        score,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        '${(prob * 100).toStringAsFixed(1)}%',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }) ?? []),
            ],
            if (predictions['over_under'] != null) ...[
              const Divider(),
              const SizedBox(height: 8),
              Text(
                'Over/Under 2.5 Goals:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Builder(
                builder: (context) {
                  final overUnder = predictions['over_under'] as Map<String, dynamic>;
                  final over = (overUnder['over_2_5'] as num? ?? 0) * 100;
                  final under = (overUnder['under_2_5'] as num? ?? 0) * 100;
                  return Column(
                    children: [
                      _buildInfoRow('Over 2.5', '${over.toStringAsFixed(1)}%'),
                      _buildInfoRow('Under 2.5', '${under.toStringAsFixed(1)}%'),
                    ],
                  );
                },
              ),
            ],
            if (predictions['both_teams_to_score'] != null) ...[
              const Divider(),
              const SizedBox(height: 8),
              _buildInfoRow(
                'Both Teams to Score',
                '${((predictions['both_teams_to_score'] as num? ?? 0) * 100).toStringAsFixed(1)}%',
              ),
            ],
            if (predictions['clean_sheet_home'] != null || predictions['clean_sheet_away'] != null) ...[
              const Divider(),
              const SizedBox(height: 8),
              if (predictions['clean_sheet_home'] != null)
                _buildInfoRow(
                  'Home Clean Sheet',
                  '${((predictions['clean_sheet_home'] as num? ?? 0) * 100).toStringAsFixed(1)}%',
                ),
              if (predictions['clean_sheet_away'] != null)
                _buildInfoRow(
                  'Away Clean Sheet',
                  '${((predictions['clean_sheet_away'] as num? ?? 0) * 100).toStringAsFixed(1)}%',
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProbabilityBar(BuildContext context, String label, num probability) {
    final percentage = (probability * 100).toStringAsFixed(1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('$percentage%', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: probability.toDouble(),
          minHeight: 8,
        ),
      ],
    );
  }

  Widget _buildTeamPerformanceCard(BuildContext context, Map<String, dynamic> teamPerformance) {
    final home = teamPerformance['home'] as Map<String, dynamic>?;
    final away = teamPerformance['away'] as Map<String, dynamic>?;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Team Performance',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            if (home != null) ...[
              Text(
                'Home Team',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              _buildTeamStats(context, home),
              const SizedBox(height: 16),
            ],
            if (away != null) ...[
              Text(
                'Away Team',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              _buildTeamStats(context, away),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTeamStats(BuildContext context, Map<String, dynamic> stats) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (stats['recent_form'] != null)
          _buildInfoRow('Recent Form', _formatForm(stats['recent_form'] as Map<String, dynamic>?)),
        if (stats['home_record'] != null)
          _buildInfoRow('Home Record', _formatRecord(stats['home_record'] as Map<String, dynamic>?)),
        if (stats['away_record'] != null)
          _buildInfoRow('Away Record', _formatRecord(stats['away_record'] as Map<String, dynamic>?)),
        if (stats['league_position'] != null)
          _buildInfoRow('League Position', '#${stats['league_position'].toString()}'),
        if (stats['points'] != null)
          _buildInfoRow('Points', stats['points'].toString()),
        if (stats['goals_scored'] != null)
          _buildInfoRow('Goals Scored', stats['goals_scored'].toString()),
        if (stats['goals_conceded'] != null)
          _buildInfoRow('Goals Conceded', stats['goals_conceded'].toString()),
        if (stats['clean_sheets'] != null)
          _buildInfoRow('Clean Sheets', stats['clean_sheets'].toString()),
        if (stats['avg_goals_per_match'] != null)
          _buildInfoRow('Avg Goals/Match', stats['avg_goals_per_match'].toStringAsFixed(2)),
        if (stats['avg_goals_conceded_per_match'] != null)
          _buildInfoRow('Avg Goals Conceded', stats['avg_goals_conceded_per_match'].toStringAsFixed(2)),
        if (stats['shots_per_match'] != null)
          _buildInfoRow('Shots/Match', stats['shots_per_match'].toStringAsFixed(1)),
        if (stats['shots_on_target_per_match'] != null)
          _buildInfoRow('Shots on Target', stats['shots_on_target_per_match'].toStringAsFixed(1)),
        if (stats['possession_avg'] != null)
          _buildInfoRow('Avg Possession', '${stats['possession_avg'].toStringAsFixed(1)}%'),
        if (stats['pass_accuracy_avg'] != null)
          _buildInfoRow('Pass Accuracy', '${stats['pass_accuracy_avg'].toStringAsFixed(1)}%'),
        if (stats['corners_per_match'] != null)
          _buildInfoRow('Corners/Match', stats['corners_per_match'].toStringAsFixed(1)),
        if (stats['fouls_per_match'] != null)
          _buildInfoRow('Fouls/Match', stats['fouls_per_match'].toStringAsFixed(1)),
      ],
    );
  }

  String _formatRecord(Map<String, dynamic>? record) {
    if (record == null) return 'N/A';
    final wins = record['wins'] ?? 0;
    final draws = record['draws'] ?? 0;
    final losses = record['losses'] ?? 0;
    final winRate = record['win_rate'] ?? 0.0;
    return 'W:$wins D:$draws L:$losses (${winRate.toStringAsFixed(1)}% win rate)';
  }

  String _formatForm(Map<String, dynamic>? form) {
    if (form == null) return 'N/A';
    final wins = form['wins'] ?? 0;
    final draws = form['draws'] ?? 0;
    final losses = form['losses'] ?? 0;
    return 'W:$wins D:$draws L:$losses';
  }

  Widget _buildKeyStatisticsCard(BuildContext context, Map<String, dynamic> keyStats) {
    final home = keyStats['home'] as Map<String, dynamic>?;
    final away = keyStats['away'] as Map<String, dynamic>?;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Key Statistics',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            if (home != null) ...[
              Text('Home Team', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              _buildStatsGrid(context, home),
              const SizedBox(height: 16),
            ],
            if (away != null) ...[
              Text('Away Team', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              _buildStatsGrid(context, away),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, Map<String, dynamic> stats) {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: stats.entries.map((entry) {
        return Chip(
          label: Text('${_formatKey(entry.key)}: ${entry.value}'),
        );
      }).toList(),
    );
  }

  Widget _buildAdvancedMetricsCard(BuildContext context, Map<String, dynamic> advancedMetrics) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Advanced Metrics',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...advancedMetrics.entries.map((entry) => _buildGenericCard(context, entry.key, entry.value)),
          ],
        ),
      ),
    );
  }

  Widget _buildTacticalAnalysisCard(BuildContext context, Map<String, dynamic> tactical) {
    final home = tactical['home'] as Map<String, dynamic>?;
    final away = tactical['away'] as Map<String, dynamic>?;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tactical Analysis',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            if (home != null) ...[
              Text(
                'Home Team',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              if (home['formation'] != null)
                _buildInfoRow('Formation', home['formation'].toString()),
              if (home['playing_style'] != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Playing Style:',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  home['playing_style'].toString(),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              if (home['strengths'] != null && (home['strengths'] as List).isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Strengths:',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: (home['strengths'] as List).map((strength) {
                    return Chip(
                      label: Text(strength.toString()),
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    );
                  }).toList(),
                ),
              ],
              if (home['weaknesses'] != null && (home['weaknesses'] as List).isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Weaknesses:',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: (home['weaknesses'] as List).map((weakness) {
                    return Chip(
                      label: Text(weakness.toString()),
                      backgroundColor: Theme.of(context).colorScheme.errorContainer.withOpacity(0.3),
                    );
                  }).toList(),
                ),
              ],
              const SizedBox(height: 16),
            ],
            if (away != null) ...[
              Text(
                'Away Team',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              if (away['formation'] != null)
                _buildInfoRow('Formation', away['formation'].toString()),
              if (away['playing_style'] != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Playing Style:',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  away['playing_style'].toString(),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              if (away['strengths'] != null && (away['strengths'] as List).isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Strengths:',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: (away['strengths'] as List).map((strength) {
                    return Chip(
                      label: Text(strength.toString()),
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    );
                  }).toList(),
                ),
              ],
              if (away['weaknesses'] != null && (away['weaknesses'] as List).isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Weaknesses:',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: (away['weaknesses'] as List).map((weakness) {
                    return Chip(
                      label: Text(weakness.toString()),
                      backgroundColor: Theme.of(context).colorScheme.errorContainer.withOpacity(0.3),
                    );
                  }).toList(),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeadToHeadCard(BuildContext context, Map<String, dynamic> h2h) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Head to Head',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            if (h2h['total_meetings'] != null)
              _buildInfoRow('Total Meetings', h2h['total_meetings'].toString()),
            if (h2h['home_wins'] != null)
              _buildInfoRow('Home Wins', h2h['home_wins'].toString()),
            if (h2h['draws'] != null)
              _buildInfoRow('Draws', h2h['draws'].toString()),
            if (h2h['away_wins'] != null)
              _buildInfoRow('Away Wins', h2h['away_wins'].toString()),
            if (h2h['avg_goals_per_match'] != null)
              _buildInfoRow('Avg Goals/Match', h2h['avg_goals_per_match'].toStringAsFixed(2)),
            if (h2h['recent_meetings'] != null && (h2h['recent_meetings'] as List).isNotEmpty) ...[
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              Text(
                'Recent Meetings:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              ...((h2h['recent_meetings'] as List).take(5).map((meeting) {
                final date = meeting['date']?.toString() ?? '';
                final score = meeting['score']?.toString() ?? 'N/A';
                final winner = meeting['winner']?.toString() ?? '';
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        date,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        score,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      if (winner.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          'Winner: $winner',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ],
                  ),
                );
              })),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRiskFactorsCard(BuildContext context, Map<String, dynamic> riskFactors) {
    final home = riskFactors['home'] as List<dynamic>?;
    final away = riskFactors['away'] as List<dynamic>?;
    
    return Card(
      color: Theme.of(context).colorScheme.errorContainer.withOpacity(0.3),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber_rounded, 
                     color: Theme.of(context).colorScheme.error, size: 24),
                const SizedBox(width: 8),
                Text(
                  'Risk Factors',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.error,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (home != null && home.isNotEmpty) ...[
              Text(
                'Home Team Risks',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              ...home.map((risk) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.circle, size: 6, 
                             color: Theme.of(context).colorScheme.error),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            risk.toString(),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 16),
            ],
            if (away != null && away.isNotEmpty) ...[
              Text(
                'Away Team Risks',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              ...away.map((risk) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.circle, size: 6, 
                             color: Theme.of(context).colorScheme.error),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            risk.toString(),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, String summary) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceVariant,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Analysis Summary',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              summary,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenericCard(BuildContext context, String key, dynamic value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _formatKey(key),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            _buildNestedField(context, key, value, isRoot: false),
          ],
        ),
      ),
    );
  }

  Widget _buildNestedField(BuildContext context, String key, dynamic value, {bool isRoot = true}) {
    if (value is Map) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isRoot)
            Text(
              _formatKey(key),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          if (!isRoot) const SizedBox(height: 4),
          ...(value as Map<String, dynamic>).entries.map((entry) {
            return Padding(
              padding: EdgeInsets.only(left: isRoot ? 0 : 12.0, top: 4.0, bottom: 4.0),
              child: _buildNestedField(context, entry.key, entry.value, isRoot: false),
            );
          }),
        ],
      );
    } else if (value is List) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isRoot)
            Text(
              '${_formatKey(key)}:',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          if (!isRoot) const SizedBox(height: 4),
          ...value.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Padding(
              padding: EdgeInsets.only(left: isRoot ? 0 : 12.0, top: 4.0, bottom: 4.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '[$index]',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 2),
                  if (item is Map || item is List)
                    _buildNestedField(context, '', item, isRoot: false)
                  else
                    Text(
                      item.toString(),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                ],
              ),
            );
          }),
        ],
      );
    } else {
      return Padding(
        padding: EdgeInsets.only(left: isRoot ? 0 : 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isRoot && key.isNotEmpty)
              Expanded(
                flex: 2,
                child: Text(
                  '${_formatKey(key)}:',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            Expanded(
              flex: 3,
              child: Text(
                value?.toString() ?? 'N/A',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }

  String _formatKey(String key) {
    return key
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}

