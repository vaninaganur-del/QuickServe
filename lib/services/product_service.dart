import '../models/product_model.dart';

/// Provides product data to the UI layer.
///
/// Currently returns static sample data keyed by category id.
/// Structured as a service so it can be swapped for a Firestore/REST
/// backed implementation later without touching any screen code.
class ProductService {
  const ProductService();

  static const List<Product> _allProducts = [
    // Drinks
    Product(
      id: 'drink_latte',
      categoryId: 'drinks',
      name: 'Caffè Latte',
      description: 'Rich espresso with steamed milk and a light foam top.',
      price: 4.50,
      imageEmoji: '☕',
    ),
    Product(
      id: 'drink_cappuccino',
      categoryId: 'drinks',
      name: 'Cappuccino',
      description: 'Bold espresso topped with thick, velvety milk foam.',
      price: 4.25,
      imageEmoji: '☕',
    ),
    Product(
      id: 'drink_icedtea',
      categoryId: 'drinks',
      name: 'Iced Peach Tea',
      description: 'Chilled black tea infused with sweet peach flavor.',
      price: 3.75,
      imageEmoji: '🧊',
    ),
    Product(
      id: 'drink_smoothie',
      categoryId: 'drinks',
      name: 'Berry Smoothie',
      description: 'Blended mixed berries with yogurt and a hint of honey.',
      price: 5.25,
      imageEmoji: '🥤',
    ),

    // Meals
    Product(
      id: 'meal_burger',
      categoryId: 'meals',
      name: 'Classic Cheeseburger',
      description: 'Beef patty, cheddar, lettuce, tomato, and house sauce.',
      price: 8.99,
      imageEmoji: '🍔',
    ),
    Product(
      id: 'meal_chicken',
      categoryId: 'meals',
      name: 'Grilled Chicken Wrap',
      description: 'Grilled chicken, greens, and garlic yogurt in a wrap.',
      price: 7.99,
      imageEmoji: '🌯',
    ),
    Product(
      id: 'meal_pasta',
      categoryId: 'meals',
      name: 'Creamy Alfredo Pasta',
      description: 'Fettuccine tossed in a rich parmesan cream sauce.',
      price: 9.49,
      imageEmoji: '🍝',
    ),
    Product(
      id: 'meal_pizza',
      categoryId: 'meals',
      name: 'Margherita Pizza',
      description: 'Wood-fired crust, mozzarella, basil, and tomato sauce.',
      price: 10.99,
      imageEmoji: '🍕',
    ),

    // Snacks
    Product(
      id: 'snack_fries',
      categoryId: 'snacks',
      name: 'Crispy Fries',
      description: 'Golden fries seasoned with sea salt.',
      price: 3.49,
      imageEmoji: '🍟',
    ),
    Product(
      id: 'snack_nuggets',
      categoryId: 'snacks',
      name: 'Chicken Nuggets',
      description: 'Six crispy, juicy chicken nuggets with dip.',
      price: 4.99,
      imageEmoji: '🍗',
    ),
    Product(
      id: 'snack_onionrings',
      categoryId: 'snacks',
      name: 'Onion Rings',
      description: 'Beer-battered onion rings, crispy and golden.',
      price: 3.99,
      imageEmoji: '🧅',
    ),
    Product(
      id: 'snack_pretzel',
      categoryId: 'snacks',
      name: 'Soft Pretzel',
      description: 'Warm, buttery pretzel with a side of cheese sauce.',
      price: 3.25,
      imageEmoji: '🥨',
    ),

    // Desserts
    Product(
      id: 'dessert_icecream',
      categoryId: 'desserts',
      name: 'Vanilla Ice Cream',
      description: 'Creamy vanilla bean ice cream, two scoops.',
      price: 3.99,
      imageEmoji: '🍦',
    ),
    Product(
      id: 'dessert_brownie',
      categoryId: 'desserts',
      name: 'Fudge Brownie',
      description: 'Warm chocolate brownie with a gooey center.',
      price: 4.49,
      imageEmoji: '🍫',
    ),
    Product(
      id: 'dessert_donut',
      categoryId: 'desserts',
      name: 'Glazed Donut',
      description: 'Soft, fluffy donut with a sweet glaze coating.',
      price: 2.75,
      imageEmoji: '🍩',
    ),
    Product(
      id: 'dessert_cake',
      categoryId: 'desserts',
      name: 'Chocolate Cake Slice',
      description: 'Rich, moist chocolate cake with ganache frosting.',
      price: 5.49,
      imageEmoji: '🍰',
    ),
  ];

  /// Returns all products belonging to [categoryId].
  List<Product> getProductsByCategory(String categoryId) {
    return _allProducts
        .where((product) => product.categoryId == categoryId)
        .toList(growable: false);
  }
}
