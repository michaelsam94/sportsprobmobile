import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../../domain/entities/probability_result.dart';
import '../core/theme/app_colors.dart';

/// Probability chart widget showing win/draw/loss probabilities
class ProbabilityChart extends StatelessWidget {
  final ProbabilityResult probability;
  final bool showLabels;
  final double height;

  const ProbabilityChart({
    super.key,
    required this.probability,
    this.showLabels = true,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      height: height,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showLabels)
            Text(
              'Match Probabilities',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: _ProbabilityBar(
                    label: 'Home Win',
                    probability: probability.homeWinProbability,
                    color: AppColors.homeWin,
                    showLabel: showLabels,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProbabilityBar(
                    label: 'Draw',
                    probability: probability.drawProbability,
                    color: AppColors.drawResult,
                    showLabel: showLabels,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProbabilityBar(
                    label: 'Away Win',
                    probability: probability.awayWinProbability,
                    color: AppColors.awayWin,
                    showLabel: showLabels,
                  ),
                ),
              ],
            ),
          ),
          if (showLabels) ...[
            const SizedBox(height: 8),
            _ProbabilityLegend(probability: probability),
          ],
        ],
      ),
    );
  }
}

/// Individual probability bar
class _ProbabilityBar extends StatelessWidget {
  final String label;
  final double probability;
  final Color color;
  final bool showLabel;

  const _ProbabilityBar({
    required this.label,
    required this.probability,
    required this.color,
    required this.showLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percentage = (probability * 100).clamp(0.0, 100.0);
    final barHeight = percentage / 100;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (showLabel)
          Text(
            '${percentage.toStringAsFixed(1)}%',
            style: theme.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        const SizedBox(height: 4),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  // Background bar
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(8),
                      ),
                    ),
                  ),
                  // Filled bar
                  FractionallySizedBox(
                    heightFactor: barHeight,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        if (showLabel) ...[
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.labelSmall,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }
}

/// Probability legend
class _ProbabilityLegend extends StatelessWidget {
  final ProbabilityResult probability;

  const _ProbabilityLegend({required this.probability});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _LegendItem(
          label: 'Home',
          value: probability.homeWinProbability,
          color: AppColors.homeWin,
        ),
        _LegendItem(
          label: 'Draw',
          value: probability.drawProbability,
          color: AppColors.drawResult,
        ),
        _LegendItem(
          label: 'Away',
          value: probability.awayWinProbability,
          color: AppColors.awayWin,
        ),
      ],
    );
  }
}

/// Legend item
class _LegendItem extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _LegendItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$label: ${(value * 100).toStringAsFixed(1)}%',
          style: theme.textTheme.labelSmall,
        ),
      ],
    );
  }
}

/// Circular probability chart
class CircularProbabilityChart extends StatelessWidget {
  final ProbabilityResult probability;
  final double size;

  const CircularProbabilityChart({
    super.key,
    required this.probability,
    this.size = 200,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CircularProbabilityPainter(probability),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Confidence',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 4),
              Text(
                '${(probability.confidence * 100).toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom painter for circular probability chart
class _CircularProbabilityPainter extends CustomPainter {
  final ProbabilityResult probability;

  _CircularProbabilityPainter(this.probability);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    double startAngle = -math.pi / 2; // Start from top

    // Home win
    final homeSweep = probability.homeWinProbability * 2 * math.pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      homeSweep,
      false,
      Paint()
        ..color = AppColors.homeWin
        ..strokeWidth = 20
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
    startAngle += homeSweep;

    // Draw
    final drawSweep = probability.drawProbability * 2 * math.pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      drawSweep,
      false,
      Paint()
        ..color = AppColors.drawResult
        ..strokeWidth = 20
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
    startAngle += drawSweep;

    // Away win
    final awaySweep = probability.awayWinProbability * 2 * math.pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      awaySweep,
      false,
      Paint()
        ..color = AppColors.awayWin
        ..strokeWidth = 20
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

