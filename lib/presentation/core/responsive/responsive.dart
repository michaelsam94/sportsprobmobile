import 'package:flutter/material.dart';

/// Responsive breakpoints
class Breakpoints {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
}

/// Responsive utility class
class Responsive {
  final BuildContext context;
  final MediaQueryData mediaQuery;

  Responsive(this.context) : mediaQuery = MediaQuery.of(context);

  /// Screen width
  double get width => mediaQuery.size.width;

  /// Screen height
  double get height => mediaQuery.size.height;

  /// Is mobile device
  bool get isMobile => width < Breakpoints.mobile;

  /// Is tablet device
  bool get isTablet => width >= Breakpoints.mobile && width < Breakpoints.desktop;

  /// Is desktop device
  bool get isDesktop => width >= Breakpoints.desktop;

  /// Get responsive padding
  EdgeInsets get padding => EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : isTablet ? 32 : 48,
        vertical: isMobile ? 8 : 16,
      );

  /// Get responsive column count for grid
  int get gridColumnCount {
    if (isMobile) return 1;
    if (isTablet) return 2;
    return 3;
  }

  /// Get responsive font scale
  double get fontScale => isMobile ? 1.0 : isTablet ? 1.1 : 1.2;
}

/// Extension on BuildContext for responsive utilities
extension ResponsiveExtension on BuildContext {
  Responsive get responsive => Responsive(this);
}

