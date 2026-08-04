import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_durations.dart';
import '../core/theme/app_colors.dart';
import '../services/cart_service.dart';

/// A floating pill button showing the current cart item count.
/// Tapping it invokes [onTap] — the hosting screen decides what that
/// does (usually opening the cart panel).
class FloatingCartButton extends StatelessWidget {
  final VoidCallback onTap;

  const FloatingCartButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Watches CartService so the badge count updates live as items
    // are added/removed anywhere else in the widget tree.
    final itemCount = context.watch<CartService>().itemCount;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: const LinearGradient(colors: AppColors.ctaGradient),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.5),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shopping_bag_rounded,
                  color: AppColors.textOnDark),
              const SizedBox(width: 10),
              const Text(
                'View Cart',
                style: TextStyle(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 10),
              AnimatedSwitcher(
                duration: AppDurations.fast,
                child: CircleAvatar(
                  key: ValueKey(itemCount),
                  radius: 12,
                  backgroundColor: AppColors.textOnDark,
                  child: Text(
                    '$itemCount',
                    style: const TextStyle(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
