import 'package:flutter/material.dart';
import '../../presentation/core/theme/app_colors.dart';

/// Confidence indicator widget
class ConfidenceIndicator extends StatelessWidget {
  final double confidence; // 0.0 to 1.0
  final String? label;
  final bool showPercentage;
  final ConfidenceSize size;

  const ConfidenceIndicator({
    super.key,
    required this.confidence,
    this.label,
    this.showPercentage = true,
    this.size = ConfidenceSize.medium,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _getConfidenceColor(confidence);
    final percentage = (confidence * 100).clamp(0.0, 100.0);
    final level = _getConfidenceLevel(confidence);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label!,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (showPercentage)
                Text(
                  '${percentage.toStringAsFixed(0)}%',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        _ConfidenceBar(
          confidence: confidence,
          color: color,
          size: size,
        ),
        const SizedBox(height: 4),
        Text(
          level,
          style: theme.textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Color _getConfidenceColor(double confidence) {
    if (confidence >= 0.7) {
      return AppColors.highConfidence;
    } else if (confidence >= 0.4) {
      return AppColors.mediumConfidence;
    } else {
      return AppColors.lowConfidence;
    }
  }

  String _getConfidenceLevel(double confidence) {
    if (confidence >= 0.7) {
      return 'High Confidence';
    } else if (confidence >= 0.4) {
      return 'Medium Confidence';
    } else {
      return 'Low Confidence';
    }
  }
}

/// Confidence bar
class _ConfidenceBar extends StatelessWidget {
  final double confidence;
  final Color color;
  final ConfidenceSize size;

  const _ConfidenceBar({
    required this.confidence,
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final height = size == ConfidenceSize.small ? 8.0 : size == ConfidenceSize.medium ? 12.0 : 16.0;

    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: FractionallySizedBox(
          widthFactor: confidence.clamp(0.0, 1.0),
          alignment: Alignment.centerLeft,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
        ),
      ),
    );
  }
}

/// Confidence size enum
enum ConfidenceSize {
  small,
  medium,
  large,
}

/// Compact confidence chip
class ConfidenceChip extends StatelessWidget {
  final double confidence;

  const ConfidenceChip({
    super.key,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getConfidenceColor(confidence);
    final percentage = (confidence * 100).clamp(0.0, 100.0);
    final level = _getConfidenceLevel(confidence);

    return Chip(
      avatar: CircleAvatar(
        backgroundColor: color,
        radius: 6,
      ),
      label: Text(
        '$level (${percentage.toStringAsFixed(0)}%)',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: color.withOpacity(0.1),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }

  Color _getConfidenceColor(double confidence) {
    if (confidence >= 0.7) {
      return AppColors.highConfidence;
    } else if (confidence >= 0.4) {
      return AppColors.mediumConfidence;
    } else {
      return AppColors.lowConfidence;
    }
  }

  String _getConfidenceLevel(double confidence) {
    if (confidence >= 0.7) {
      return 'High';
    } else if (confidence >= 0.4) {
      return 'Medium';
    } else {
      return 'Low';
    }
  }
}

