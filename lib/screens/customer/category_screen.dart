import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/helpers/page_transition_helper.dart';
import '../../core/helpers/responsive_helper.dart';
import '../../core/theme/app_colors.dart';
import '../../services/category_service.dart';
import '../../widgets/gradient_background.dart';
import 'menu_screen.dart';
import 'widgets/category_card.dart';

/// Displays the four menu categories as large glass cards.
/// Grid column count adapts responsively via [ResponsiveHelper].
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  static const CategoryService _service = CategoryService();

  @override
  Widget build(BuildContext context) {
    final categories = _service.getCategories();
    final columns = ResponsiveHelper.categoryColumns(context);

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Header(),
                const SizedBox(height: AppSpacing.xl),
                Expanded(
                  child: GridView.builder(
                    itemCount: categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: AppSpacing.lg,
                      mainAxisSpacing: AppSpacing.lg,
                      childAspectRatio: columns == 1 ? 2.4 : 1.15,
                    ),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return CategoryCard(
                        category: category,
                        onTap: () {
                          Navigator.of(context).push(
                            PageTransitionHelper.fadeScale(
                              MenuScreen(category: category),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Screen header: back button + title. Kept private since it's only
/// used within this screen.
class _Header extends StatelessWidget {
  const _Header();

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
          'What would you like?',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.textOnDark,
              ),
        ),
      ],
    );
  }
}
