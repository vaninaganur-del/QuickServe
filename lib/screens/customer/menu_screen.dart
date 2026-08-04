import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/helpers/cart_panel_launcher.dart';
import '../../core/helpers/responsive_helper.dart';
import '../../core/theme/app_colors.dart';
import '../../models/category_model.dart';
import '../../services/cart_service.dart';
import '../../services/product_service.dart';
import '../../widgets/floating_cart_button.dart';
import '../../widgets/gradient_background.dart';
import '../../widgets/product_card.dart';

/// Displays every product belonging to [category] as a responsive grid
/// of [ProductCard]s, with a floating cart button anchored bottom-right.
class MenuScreen extends StatelessWidget {
  final CategoryModel category;

  const MenuScreen({super.key, required this.category});

  static const ProductService _productService = ProductService();

  @override
  Widget build(BuildContext context) {
    final products = _productService.getProductsByCategory(category.id);
    final columns = ResponsiveHelper.categoryColumns(context) + 1;

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _MenuHeader(category: category),
                    const SizedBox(height: AppSpacing.lg),
                    Expanded(
                      child: GridView.builder(
                        // Extra bottom padding keeps the last row clear
                        // of the floating cart button.
                        padding:
                            const EdgeInsets.only(bottom: AppSpacing.xxxl),
                        itemCount: products.length,
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns.clamp(1, 4),
                          crossAxisSpacing: AppSpacing.md,
                          mainAxisSpacing: AppSpacing.md,
                          childAspectRatio: 0.82,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return ProductCard(
                            product: product,
                            onAdd: () =>
                                context.read<CartService>().addItem(product),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              // Floating cart button, pinned to the bottom-right corner.
              Positioned(
                right: AppSpacing.xl,
                bottom: AppSpacing.xl,
                child: FloatingCartButton(
                  onTap: () => CartPanelLauncher.show(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuHeader extends StatelessWidget {
  final CategoryModel category;

  const _MenuHeader({required this.category});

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
        Text('${category.emoji} ', style: const TextStyle(fontSize: 26)),
        Text(
          category.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.textOnDark,
              ),
        ),
      ],
    );
  }
}
