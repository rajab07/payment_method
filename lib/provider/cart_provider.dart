import 'package:flutter/material.dart';
import 'package:payment/models.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _catalog = [
    Product(
      id: "p1",
      name: "Coffee Beans",
      description: "Freshly roasted Arabica",
      price: 12.99,
    ),
    Product(
      id: "p2",
      name: "Headphones",
      description: "Wireless AirPods",
      price: 22.00,
    ),
    Product(
      id: "p3",
      name: "Speakers",
      description: "Loud and clear sound quality",
      price: 12.99,
    ),
    Product(
      id: "p4",
      name: "Watch",
      description: "Branded watch for men",
      price: 100.00,
    ),
  ];

  List<Product> get products => List.unmodifiable(_catalog);

  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0.0, (sum, item) => sum + item.total);

  int quantityFor(String productId) => _items[productId]?.quantity ?? 0;

  bool contains(String productId) => _items.containsKey(productId);

  void addToCart(Product product) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void decrement(String productId) {
    final existing = _items[productId];
    if (existing == null) return;
    if (existing.quantity > 1) {
      existing.quantity -= 1;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    if (_items.remove(productId) != null) {
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
