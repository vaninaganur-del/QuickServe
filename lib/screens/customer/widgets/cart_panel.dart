import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_shadows.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/helpers/currency_helper.dart';
import '../../../core/helpers/page_transition_helper.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/cart_service.dart';
import '../../../widgets/animated_press_button.dart';
import '../checkout_screen.dart';
import 'cart_line_item.dart';

/// The right-anchored cart panel: editable list of items, live subtotal
/// and total, and a "Proceed to Checkout" call to action.
class CartPanel extends StatelessWidget {
  const CartPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final panelWidth = screenWidth < 700 ? screenWidth : 420.0;

    return SafeArea(
      child: Container(
        width: panelWidth,
        margin: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.lightBackground,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: AppShadows.card,
        ),
        child: Consumer<CartService>(
          builder: (context, cart, _) {
            return Column(
              children: [
                _PanelHeader(itemCount: cart.itemCount),
                const Divider(height: 1),
                Expanded(
                  child: cart.isEmpty
                      ? const _EmptyCartState()
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                          itemCount: cart.items.length,
                          separatorBuilder: (_, __) =>
                              const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final item = cart.items[index];
                            return CartLineItem(
                              item: item,
                              onIncrement: () =>
                                  cart.increaseQuantity(item.product.id),
                              onDecrement: () =>
                                  cart.decreaseQuantity(item.product.id),
                              onRemove: () =>
                                  cart.removeItem(item.product.id),
                            );
                          },
                        ),
                ),
                if (!cart.isEmpty) _PanelFooter(cart: cart),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PanelHeader extends StatelessWidget {
  final int itemCount;

  const _PanelHeader({required this.itemCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Your Order ($itemCount)',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
    );
  }
}

class _EmptyCartState extends StatelessWidget {
  const _EmptyCartState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shopping_bag_outlined,
              size: 56, color: AppColors.textMuted),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Your cart is empty',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class _PanelFooter extends StatelessWidget {
  final CartService cart;

  const _PanelFooter({required this.cart});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          _SummaryRow(label: 'Subtotal', value: cart.subtotal),
          const SizedBox(height: AppSpacing.xs),
          _SummaryRow(label: 'Total', value: cart.total, emphasize: true),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: AnimatedPressButton(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              onTap: () {
                Navigator.of(context).pop(); // close the panel
                Navigator.of(context).push(
                  PageTransitionHelper.fadeScale(const CheckoutScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  gradient: const LinearGradient(colors: AppColors.ctaGradient),
                ),
                child: const Text(
                  'Proceed to Checkout',
                  style: TextStyle(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final bool emphasize;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = emphasize
        ? Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            )
        : Theme.of(context).textTheme.bodyLarge;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(CurrencyHelper.format(value), style: style),
      ],
    );
  }
}
