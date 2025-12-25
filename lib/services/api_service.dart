import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  static const String base = 'https://fakestoreapi.com';

  /// Fetch all categories
  static Future<List<String>> fetchCategories() async {
    final resp = await http.get(Uri.parse('$base/products/categories'));
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body) as List;
      return data.map((e) => e.toString()).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  /// Fetch products by category
  static Future<List<ProductModel>> fetchProductsByCategory(String category) async {
    final resp = await http.get(Uri.parse('$base/products/category/$category'));
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body) as List;
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products by category');
    }
  }

  /// Fetch a single product by ID
  static Future<ProductModel> fetchProductById(int id) async {
    final resp = await http.get(Uri.parse('$base/products/$id'));
    if (resp.statusCode == 200) {
      return ProductModel.fromJson(jsonDecode(resp.body));
    } else {
      throw Exception('Failed to load product');
    }
  }

  /// Fetch all products
  static Future<List<ProductModel>> fetchAllProducts() async {
    final resp = await http.get(Uri.parse('$base/products'));
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body) as List;
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load all products');
    }
  }

  /// Compatibility for DashboardScreen
  static Future<List<ProductModel>> getAllProducts() async => await fetchAllProducts();
}
