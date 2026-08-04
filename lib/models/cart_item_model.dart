import 'package:flutter/foundation.dart';
import 'product_model.dart';

/// A [Product] paired with the quantity the customer wants to order.
/// Mutable by design (quantity changes constantly) but only ever
/// mutated through [CartService] — never directly by UI code.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get lineTotal => product.price * quantity;
}
