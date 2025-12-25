import 'package:flutter/material.dart';
import '../models/product_model.dart';

class FavoriteProvider with ChangeNotifier {
  final List<ProductModel> _favorites = [];

  List<ProductModel> get items => _favorites;

  bool isFavorite(int productId) {
    return _favorites.any((p) => p.id == productId);
  }

  void toggleFavorite(ProductModel product) {
    if (isFavorite(product.id)) {
      _favorites.removeWhere((p) => p.id == product.id);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }
}
