import 'package:flutter/material.dart';
import '../../../../core/state/async_state.dart' as app_state;
import '../../../../domain/entities/match.dart' as domain;
import '../pages/analytics_page.dart';

/// Widget to display match details
class MatchDetailsWidget extends StatelessWidget {
  final domain.Match match;
  final app_state.AsyncState<Map<String, dynamic>> analyticsState;

  const MatchDetailsWidget({
    super.key,
    required this.match,
    required this.analyticsState,
  });

  @override
  Widget build(BuildContext context) {
    // Debug: Log the analytics state
    debugPrint('MatchDetailsWidget - BUILD - Analytics State: ${analyticsState.runtimeType}');
    if (analyticsState is app_state.AsyncSuccess<Map<String, dynamic>>) {
      final successState = analyticsState as app_state.AsyncSuccess<Map<String, dynamic>>;
      debugPrint('MatchDetailsWidget - BUILD - ✅ Success! Keys: ${successState.data.keys.toList()}');
      debugPrint('MatchDetailsWidget - BUILD - Data length: ${successState.data.length}');
    } else if (analyticsState is app_state.AsyncLoading) {
      debugPrint('MatchDetailsWidget - BUILD - ⏳ Loading...');
    } else if (analyticsState is app_state.AsyncError) {
      final errorState = analyticsState as app_state.AsyncError;
      debugPrint('MatchDetailsWidget - BUILD - ❌ Error: ${errorState.message}');
    } else if (analyticsState is app_state.AsyncInitial) {
      debugPrint('MatchDetailsWidget - BUILD - 🔵 Initial');
    }
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Match Info
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${match.homeTeamName} vs ${match.awayTeamName}',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  if (match.homeScore != null && match.awayScore != null)
                    Text(
                      '${match.homeScore} - ${match.awayScore}',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  const SizedBox(height: 8),
                  if (match.status != null)
                    Chip(
                      label: Text(match.status!.toUpperCase()),
                      backgroundColor: match.isLive ? Colors.red : Colors.grey,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Match Details
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Match Details',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  _buildDetailRow('Date', _formatDate(match.scheduledTime)),
                  if (match.leagueName != null)
                    _buildDetailRow('League', match.leagueName!),
                  if (match.venue != null) _buildDetailRow('Venue', match.venue!),
                  if (match.season != null)
                    _buildDetailRow('Season', match.season.toString()),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Gemini AI Analytics Section
          switch (analyticsState) {
            app_state.AsyncInitial() => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 16),
                      Text(
                        'Loading Gemini AI analysis...',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            app_state.AsyncLoading() => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 16),
                      Text(
                        'Loading Gemini AI analysis...',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'This may take a few seconds',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            app_state.AsyncSuccess<Map<String, dynamic>>(:final data) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            'Gemini AI Analysis',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Show predictions if available
                      if (data['predictions'] != null) ...[
                        _buildPredictionsSection(context, data['predictions'] as Map<String, dynamic>),
                        const SizedBox(height: 16),
                      ],
                      // Show key stats
                      if (data['key_statistics'] != null) ...[
                        _buildKeyStatsSection(context, data['key_statistics'] as Map<String, dynamic>),
                        const SizedBox(height: 16),
                      ],
                      // Link to full analysis
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AnalyticsPage(matchId: match.id),
                            ),
                          );
                        },
                        icon: const Icon(Icons.analytics),
                        label: const Text('View Full Analysis'),
                      ),
                    ],
                  ),
                ),
              ),
            app_state.AsyncError(:final message) => Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Error loading analysis: $message',
                    style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer),
                  ),
                ),
              ),
          },
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildPredictionsSection(BuildContext context, Map<String, dynamic> predictions) {
    final probabilities = predictions['probabilities'] as Map<String, dynamic>?;
    if (probabilities == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Predictions',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        _buildProbabilityRow('Home Win', probabilities['home_win'] as num? ?? 0),
        _buildProbabilityRow('Draw', probabilities['draw'] as num? ?? 0),
        _buildProbabilityRow('Away Win', probabilities['away_win'] as num? ?? 0),
      ],
    );
  }

  Widget _buildProbabilityRow(String label, num probability) {
    final percentage = (probability * 100).toStringAsFixed(1);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(label),
          ),
          SizedBox(
            width: 100,
            child: LinearProgressIndicator(
              value: probability.toDouble(),
              minHeight: 6,
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 50,
            child: Text(
              '$percentage%',
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyStatsSection(BuildContext context, Map<String, dynamic> keyStats) {
    final home = keyStats['home'] as Map<String, dynamic>?;
    final away = keyStats['away'] as Map<String, dynamic>?;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Key Statistics',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (home != null) ...[
          Text('Home:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: home.entries.take(5).map((e) {
              return Chip(
                label: Text('${_formatKey(e.key)}: ${e.value}'),
                labelStyle: const TextStyle(fontSize: 12),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
        ],
        if (away != null) ...[
          Text('Away:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: away.entries.take(5).map((e) {
              return Chip(
                label: Text('${_formatKey(e.key)}: ${e.value}'),
                labelStyle: const TextStyle(fontSize: 12),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  String _formatKey(String key) {
    return key
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}

