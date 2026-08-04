import 'package:flutter/material.dart';

/// Breakpoint-based helpers so layouts adapt across tablets, iPads,
/// and desktop browsers without duplicating layout logic per screen.
class ResponsiveHelper {
  ResponsiveHelper._();

  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1100;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  /// Grid column count for the category screen based on available width.
  static int categoryColumns(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) return 4;
    if (width >= tabletBreakpoint) return 2;
    return 1;
  }

  /// Scales a base font/icon size gently for very large kiosk displays.
  static double scaleForWidth(BuildContext context, double base) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 1400) return base * 1.15;
    if (width >= desktopBreakpoint) return base * 1.05;
    return base;
  }
}
