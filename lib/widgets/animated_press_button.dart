import 'package:flutter/material.dart';
import '../core/constants/app_durations.dart';

/// Wraps any child with a tactile press-scale animation + ripple.
/// Used for the CTA button and category cards so every tappable
/// kiosk element feels consistent.
class AnimatedPressButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final double pressedScale;
  final BorderRadius? borderRadius;

  const AnimatedPressButton({
    super.key,
    required this.child,
    required this.onTap,
    this.pressedScale = 0.96,
    this.borderRadius,
  });

  @override
  State<AnimatedPressButton> createState() => _AnimatedPressButtonState();
}

class _AnimatedPressButtonState extends State<AnimatedPressButton> {
  bool _isPressed = false;

  void _setPressed(bool value) => setState(() => _isPressed = value);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) => _setPressed(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? widget.pressedScale : 1.0,
        duration: AppDurations.fast,
        curve: Curves.easeOut,
        child: Material(
          color: Colors.transparent,
          borderRadius: widget.borderRadius,
          child: InkWell(
            borderRadius: widget.borderRadius,
            onTap: widget.onTap,
            splashColor: Colors.white24,
            highlightColor: Colors.white10,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
