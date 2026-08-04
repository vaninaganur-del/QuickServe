import 'package:flutter/material.dart';

/// Centralized color palette for QuickServe.
/// Never hardcode a color anywhere else in the app — add it here first.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFFFF6B35); // warm citrus orange
  static const Color primaryDark = Color(0xFFE85A2A);
  static const Color secondary = Color(0xFF2EC4B6); // teal accent
  static const Color tertiary = Color(0xFFFFC857); // warm yellow

  // Backgrounds
  static const Color backgroundStart = Color(0xFF1A1A2E);
  static const Color backgroundMid = Color(0xFF16213E);
  static const Color backgroundEnd = Color(0xFF0F3460);
  static const Color lightBackground = Color(0xFFF7F8FC);

  // Glass surfaces
  static const Color glassWhite = Color(0x33FFFFFF);
  static const Color glassBorder = Color(0x4DFFFFFF);
  static const Color glassDark = Color(0x1A000000);

  // Text
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFFB8BCC8);

  // Status
  static const Color success = Color(0xFF3ECF8E);
  static const Color error = Color(0xFFFF5252);

  static const List<Color> heroGradient = [
    backgroundStart,
    backgroundMid,
    backgroundEnd,
  ];

  static const List<Color> ctaGradient = [primary, primaryDark];
}
