import 'package:flutter/material.dart';
import '../constants/app_durations.dart';

/// Centralized page-transition builder so every kiosk screen navigates
/// with the same premium fade + scale motion instead of each screen
/// re-implementing its own PageRouteBuilder.
class PageTransitionHelper {
  PageTransitionHelper._();

  static Route<T> fadeScale<T>(Widget page) {
    return PageRouteBuilder<T>(
      transitionDuration: AppDurations.pageTransition,
      reverseTransitionDuration: AppDurations.pageTransition,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
