import 'package:flutter/material.dart';

/// Represents a single menu category shown on the Category Screen.
/// Kept simple and immutable — future phases (menu items, pricing)
/// will reference this by [id].
@immutable
class CategoryModel {
  final String id;
  final String title;
  final String emoji;
  final IconData icon;
  final Color accentColor;

  const CategoryModel({
    required this.id,
    required this.title,
    required this.emoji,
    required this.icon,
    required this.accentColor,
  });
}
