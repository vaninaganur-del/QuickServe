import 'package:flutter/foundation.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';

/// Holds the customer's current order and notifies listeners on change.
///
/// Exposed to the widget tree via `ChangeNotifierProvider` in main.dart.
/// This is the single source of truth for cart state — screens and
/// widgets read from it and mutate it only through the methods below,
/// never by touching [items] directly.
class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  /// Read-only view of current cart contents.
  List<CartItem> get items => List.unmodifiable(_items);

  /// Total number of individual units across all line items
  /// (used for the floating cart badge).
  int get itemCount =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  /// Sum of all line totals. No tax/fees applied yet — that belongs
  /// to the checkout/payment phase.
  double get subtotal =>
      _items.fold(0.0, (sum, item) => sum + item.lineTotal);

  /// Alias kept distinct from [subtotal] so a future phase can add
  /// taxes/discounts to `total` without renaming call sites.
  double get total => subtotal;

  bool get isEmpty => _items.isEmpty;

  /// Adds a product to the cart. If it's already present, increments
  /// its quantity instead of creating a duplicate line item.
  void addItem(Product product) {
    final existingIndex =
        _items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex != -1) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  /// Removes a line item entirely, regardless of its quantity.
  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  /// Increases the quantity of an existing line item by one.
  void increaseQuantity(String productId) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index == -1) return;
    _items[index].quantity++;
    notifyListeners();
  }

  /// Decreases the quantity of an existing line item by one.
  /// Removes the line item entirely if quantity drops to zero.
  void decreaseQuantity(String productId) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index == -1) return;

    if (_items[index].quantity <= 1) {
      _items.removeAt(index);
    } else {
      _items[index].quantity--;
    }
    notifyListeners();
  }

  /// Empties the cart. Will be called after a successful payment
  /// once the payment phase is implemented.
  void clear() {
    _items.clear();
    notifyListeners();
  }
}
