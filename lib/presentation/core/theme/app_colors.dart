import 'package:flutter/material.dart';

/// App-specific color constants
class AppColors {
  // Match status colors
  static const Color live = Color(0xFFE53935);
  static const Color scheduled = Color(0xFF2196F3);
  static const Color finished = Color(0xFF757575);

  // Result colors
  static const Color win = Color(0xFF4CAF50);
  static const Color draw = Color(0xFFFF9800);
  static const Color loss = Color(0xFFF44336);

  // Confidence levels
  static const Color highConfidence = Color(0xFF4CAF50);
  static const Color mediumConfidence = Color(0xFFFF9800);
  static const Color lowConfidence = Color(0xFFF44336);

  // Probability colors
  static const Color homeWin = Color(0xFF2196F3);
  static const Color awayWin = Color(0xFF9C27B0);
  static const Color drawResult = Color(0xFFFF9800);

  // Background colors
  static const Color surfaceLight = Color(0xFFF5F5F5);
  static const Color surfaceDark = Color(0xFF1C1B1F);

  // Text colors
  static const Color textPrimary = Color(0xFF1C1B1F);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textDisabled = Color(0xFFBDBDBD);

  // Border colors
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFF424242);
}

