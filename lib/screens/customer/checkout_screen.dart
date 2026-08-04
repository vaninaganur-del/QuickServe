import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/helpers/currency_helper.dart';
import '../../core/theme/app_colors.dart';
import '../../services/cart_service.dart';
import '../../widgets/animated_press_button.dart';
import '../../widgets/gradient_background.dart';
import 'widgets/cart_line_item.dart';

/// Read-only order summary shown before payment.
///
/// Payment is intentionally NOT wired up yet — the CTA at the bottom
/// is a placeholder for the payment phase.
class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _CheckoutHeader(),
                const SizedBox(height: AppSpacing.lg),
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: Consumer<CartService>(
                        builder: (context, cart, _) {
                          return Container(
                            decoration: BoxDecoration(
                              color: AppColors.lightBackground,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.lg),
                              boxShadow: AppShadows.card,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.all(AppSpacing.lg),
                                  child: Text(
                                    'Order Summary',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium,
                                  ),
                                ),
                                const Divider(height: 1),
                                if (cart.isEmpty)
                                  const Padding(
                                    padding:
                                        EdgeInsets.all(AppSpacing.xxl),
                                    child: Text('Your cart is empty.'),
                                  )
                                else
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.lg,
                                    ),
                                    child: Column(
                                      children: [
                                        for (final item in cart.items)
                                          CartLineItem(
                                            item: item,
                                            showControls: false,
                                          ),
                                      ],
                                    ),
                                  ),
                                const Divider(height: 1),
                                Padding(
                                  padding:
                                      const EdgeInsets.all(AppSpacing.lg),
                                  child: _TotalRow(total: cart.total),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                const _ProceedToPaymentButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckoutHeader extends StatelessWidget {
  const _CheckoutHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          color: AppColors.textOnDark,
          iconSize: 22,
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          'Checkout',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.textOnDark,
              ),
        ),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  final double total;

  const _TotalRow({required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Total', style: Theme.of(context).textTheme.headlineMedium),
        Text(
          CurrencyHelper.format(total),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w800,
              ),
        ),
      ],
    );
  }
}

class _ProceedToPaymentButton extends StatelessWidget {
  const _ProceedToPaymentButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AnimatedPressButton(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: () {
          // Payment is not implemented yet — this is a placeholder
          // hook for the upcoming payment phase.
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Payment integration coming in a later phase.'),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            gradient: const LinearGradient(colors: AppColors.ctaGradient),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.5),
                blurRadius: 28,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Text(
            'Proceed to Payment',
            style: TextStyle(
              color: AppColors.textOnDark,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
