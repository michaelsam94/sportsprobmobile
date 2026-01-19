import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/match.dart';
import '../../domain/entities/probability_result.dart';
import '../core/responsive/responsive.dart';
import '../core/theme/app_colors.dart';
import '../widgets/match_card.dart';
import '../widgets/probability_chart.dart';
import '../widgets/confidence_indicator.dart';
import '../widgets/accessibility_wrapper.dart';

/// Match Details Screen with Material 3 design
/// 
/// Widget Tree:
/// - Scaffold
///   - AppBar
///   - Body (SingleChildScrollView)
///     - Column
///       - MatchCard (match info)
///       - ProbabilitySection
///         - ProbabilityChart
///         - ConfidenceIndicator
///       - StatisticsSection (if available)
///       - AdditionalInfoSection
class MatchDetailsScreen extends ConsumerWidget {
  final Match match;
  final ProbabilityResult? probability;

  const MatchDetailsScreen({
    super.key,
    required this.match,
    this.probability,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final responsive = context.responsive;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Details'),
      ),
      body: SingleChildScrollView(
        padding: responsive.padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Match card
            AccessibleCard(
              label: 'Match information: ${match.homeTeamName} vs ${match.awayTeamName}',
              hint: 'Tap to view more details',
              child: MatchCard(
                match: match,
                showDetails: true,
              ),
            ),

            // Probability section
            if (probability != null) ...[
              const SizedBox(height: 24),
              _ProbabilitySection(probability: probability!),
            ],

            // Statistics section
            const SizedBox(height: 24),
            _StatisticsSection(match: match),

            // Additional info
            const SizedBox(height: 24),
            _AdditionalInfoSection(match: match),
          ],
        ),
      ),
    );
  }
}

/// Probability section widget
class _ProbabilitySection extends StatelessWidget {
  final ProbabilityResult probability;

  const _ProbabilitySection({required this.probability});

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Match Predictions',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Probability chart
            AccessibilityWrapper(
              label: 'Probability chart showing match outcome predictions',
              child: ProbabilityChart(
                probability: probability,
                height: responsive.isMobile ? 200 : 250,
              ),
            ),

            const SizedBox(height: 24),

            // Confidence indicator
            AccessibilityWrapper(
              label: 'Prediction confidence level',
              child: ConfidenceIndicator(
                confidence: probability.confidence,
                label: 'Confidence',
                size: ConfidenceSize.large,
              ),
            ),

            // Probability breakdown
            const SizedBox(height: 16),
            _ProbabilityBreakdown(probability: probability),
          ],
        ),
      ),
    );
  }
}

/// Probability breakdown
class _ProbabilityBreakdown extends StatelessWidget {
  final ProbabilityResult probability;

  const _ProbabilityBreakdown({required this.probability});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _BreakdownRow(
          label: 'Home Win',
          value: probability.homeWinProbability,
          color: AppColors.homeWin,
        ),
        const SizedBox(height: 8),
        _BreakdownRow(
          label: 'Draw',
          value: probability.drawProbability,
          color: AppColors.drawResult,
        ),
        const SizedBox(height: 8),
        _BreakdownRow(
          label: 'Away Win',
          value: probability.awayWinProbability,
          color: AppColors.awayWin,
        ),
      ],
    );
  }
}

/// Breakdown row
class _BreakdownRow extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _BreakdownRow({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium,
        ),
        Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${(value * 100).toStringAsFixed(1)}%',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Statistics section
class _StatisticsSection extends StatelessWidget {
  final Match match;

  const _StatisticsSection({required this.match});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (match.stats == null || match.stats!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Match Statistics',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...match.stats!.entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _StatRow(
                  label: entry.key,
                  value: entry.value.toString(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Stat row
class _StatRow extends StatelessWidget {
  final String label;
  final String value;

  const _StatRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          _formatLabel(label),
          style: theme.textTheme.bodyMedium,
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _formatLabel(String label) {
    return label
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}

/// Additional info section
class _AdditionalInfoSection extends StatelessWidget {
  final Match match;

  const _AdditionalInfoSection({required this.match});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Additional Information',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (match.venue != null)
              _InfoRow(
                icon: Icons.location_on,
                label: 'Venue',
                value: match.venue!,
              ),
            if (match.weatherCondition != null)
              _InfoRow(
                icon: Icons.wb_sunny,
                label: 'Weather',
                value: match.weatherCondition!,
              ),
            if (match.temperature != null)
              _InfoRow(
                icon: Icons.thermostat,
                label: 'Temperature',
                value: '${match.temperature}°C',
              ),
          ],
        ),
      ),
    );
  }
}

/// Info row
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

