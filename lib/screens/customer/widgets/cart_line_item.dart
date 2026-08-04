import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/helpers/currency_helper.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/cart_item_model.dart';
import '../../../widgets/quantity_stepper.dart';

/// A single row representing one [CartItem].
///
/// Used by both the cart panel (editable, with +/- and remove) and the
/// checkout screen (read-only summary) via [showControls].
class CartLineItem extends StatelessWidget {
  final CartItem item;
  final bool showControls;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final VoidCallback? onRemove;

  const CartLineItem({
    super.key,
    required this.item,
    this.showControls = true,
    this.onIncrement,
    this.onDecrement,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final product = item.product;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Text(product.imageEmoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  '${CurrencyHelper.format(product.price)} each',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          if (showControls) ...[
            QuantityStepper(
              quantity: item.quantity,
              onIncrement: onIncrement ?? () {},
              onDecrement: onDecrement ?? () {},
            ),
            IconButton(
              onPressed: onRemove,
              icon: const Icon(Icons.close_rounded, size: 18),
              color: AppColors.textMuted,
              tooltip: 'Remove',
            ),
          ] else
            Text(
              'x${item.quantity}',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          const SizedBox(width: AppSpacing.sm),
          SizedBox(
            width: 64,
            child: Text(
              CurrencyHelper.format(item.lineTotal),
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
