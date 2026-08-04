import 'package:flutter/foundation.dart';

/// Represents a single sellable menu item within a category.
/// [imageEmoji] is a placeholder visual until real product photography
/// is wired up — swap for a network/asset image path later without
/// changing any screen code.
@immutable
class Product {
  final String id;
  final String categoryId;
  final String name;
  final String description;
  final double price;
  final String imageEmoji;

  const Product({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.price,
    required this.imageEmoji,
  });
}
