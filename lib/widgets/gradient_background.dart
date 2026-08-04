import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// Full-screen animated gradient backdrop used across kiosk screens.
/// Subtle radial glows drift slowly to keep the background feeling alive
/// without distracting from the foreground content.
class GradientBackground extends StatefulWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  State<GradientBackground> createState() => _GradientBackgroundState();
}

class _GradientBackgroundState extends State<GradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        return Stack(
          children: [
            // Base gradient
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.heroGradient,
                ),
              ),
            ),
            // Drifting glow #1
            Positioned(
              left: -120 + (t * 60),
              top: -100 + (t * 40),
              child: _glowCircle(AppColors.primary, 320),
            ),
            // Drifting glow #2
            Positioned(
              right: -100 - (t * 40),
              bottom: -120 - (t * 30),
              child: _glowCircle(AppColors.secondary, 380),
            ),
            widget.child,
          ],
        );
      },
    );
  }

  Widget _glowCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: 0.35),
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}
