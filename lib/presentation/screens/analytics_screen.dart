import 'package:flutter/material.dart';
import '../../domain/entities/probability_result.dart';
import '../core/responsive/responsive.dart';
import '../widgets/probability_chart.dart';
import '../widgets/confidence_indicator.dart';
import '../widgets/accessibility_wrapper.dart';

/// Analytics Screen with Material 3 design
/// 
/// Widget Tree:
/// - Scaffold
///   - AppBar
///   - Body (SingleChildScrollView)
///     - Column
///       - ProbabilityChart (bar chart)
///       - CircularProbabilityChart
///       - ConfidenceIndicator
///       - DetailedAnalyticsSection
class AnalyticsScreen extends StatelessWidget {
  final ProbabilityResult probability;
  final Map<String, dynamic>? additionalData;

  const AnalyticsScreen({
    super.key,
    required this.probability,
    this.additionalData,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final responsive = context.responsive;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Analytics'),
      ),
      body: SingleChildScrollView(
        padding: responsive.padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bar chart
            Card(
              child: AccessibilityWrapper(
                label: 'Probability bar chart showing match outcome predictions',
                child: ProbabilityChart(
                  probability: probability,
                  height: responsive.isMobile ? 200 : 250,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Circular chart and confidence
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            'Probability Distribution',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          AccessibilityWrapper(
                            label: 'Circular probability chart',
                            child: CircularProbabilityChart(
                              probability: probability,
                              size: responsive.isMobile ? 150 : 200,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: AccessibilityWrapper(
                        label: 'Prediction confidence indicator',
                        child: ConfidenceIndicator(
                          confidence: probability.confidence,
                          label: 'Confidence Level',
                          size: ConfidenceSize.large,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Detailed analytics
            if (additionalData != null && additionalData!.isNotEmpty)
              _DetailedAnalyticsSection(data: additionalData!),
          ],
        ),
      ),
    );
  }
}

/// Detailed analytics section
class _DetailedAnalyticsSection extends StatelessWidget {
  final Map<String, dynamic> data;

  const _DetailedAnalyticsSection({required this.data});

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
              'Detailed Analytics',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...data.entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _AnalyticsRow(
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

/// Analytics row
class _AnalyticsRow extends StatelessWidget {
  final String label;
  final String value;

  const _AnalyticsRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            _formatLabel(label),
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
    );
  }

  String _formatLabel(String label) {
    return label
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}

