import 'package:flutter/material.dart';
import '../../screens/customer/widgets/cart_panel.dart';

/// Opens the [CartPanel] as a right-anchored sliding overlay.
/// Centralized here so every screen that needs to show the cart
/// (menu screen today, others later) calls one line instead of
/// duplicating the dialog/transition setup.
class CartPanelLauncher {
  CartPanelLauncher._();

  static Future<void> show(BuildContext context) {
    return showGeneralDialog(
      context: context,
      barrierLabel: 'Cart',
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const Align(
          alignment: Alignment.centerRight,
          child: CartPanel(),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }
}
