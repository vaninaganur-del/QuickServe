import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/category_model.dart';

/// Provides category data to the UI layer.
///
/// Currently returns static data. Structured as a service so it can be
/// swapped for a Firestore/REST-backed implementation later without
/// touching any screen code.
class CategoryService {
  const CategoryService();

  List<CategoryModel> getCategories() {
    return const [
      CategoryModel(
        id: 'drinks',
        title: 'Drinks',
        emoji: '☕',
        icon: Icons.local_cafe_rounded,
        accentColor: AppColors.secondary,
      ),
      CategoryModel(
        id: 'meals',
        title: 'Meals',
        emoji: '🍔',
        icon: Icons.lunch_dining_rounded,
        accentColor: AppColors.primary,
      ),
      CategoryModel(
        id: 'snacks',
        title: 'Snacks',
        emoji: '🍟',
        icon: Icons.fastfood_rounded,
        accentColor: AppColors.tertiary,
      ),
      CategoryModel(
        id: 'desserts',
        title: 'Desserts',
        emoji: '🍰',
        icon: Icons.icecream_rounded,
        accentColor: Color(0xFFE85AA0),
      ),
    ];
  }
}
