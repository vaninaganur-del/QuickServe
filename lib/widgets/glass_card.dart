import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/constants/app_radius.dart';
import '../core/theme/app_colors.dart';

/// A frosted-glass card: blurred backdrop + translucent fill + soft border.
/// The single reusable building block for glassmorphism across the app.
class GlassCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double blurSigma;

  const GlassCard({
    super.key,
    required this.child,
    this.borderRadius = AppRadius.lg,
    this.padding = const EdgeInsets.all(24),
    this.blurSigma = 18,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.glassWhite,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: AppColors.glassBorder, width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }
}
