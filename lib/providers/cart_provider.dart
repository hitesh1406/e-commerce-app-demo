// providers/cart_provider.dart
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  int get itemCount => _items.values.fold(0, (s, e) => s + e.qty);

  double get totalPrice =>
      _items.values.fold(0.0, (s, e) => s + e.qty * e.product.price);

  bool contains(int productId) => _items.containsKey(productId);

  void addProduct(ProductModel product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.qty += 1;
    } else {
      _items[product.id] = CartItem(product: product, qty: 1);
    }
    notifyListeners();
  }

  void removeProduct(int productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void changeQty(int productId, int delta) {
    if (!_items.containsKey(productId)) return;
    _items[productId]!.qty += delta;
    if (_items[productId]!.qty <= 0) _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
