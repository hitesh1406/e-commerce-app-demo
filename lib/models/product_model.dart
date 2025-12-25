class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String image;
  final double rating;
  final int ratingCount;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    required this.rating,
    required this.ratingCount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: json['rating']?['rate'] != null
          ? double.tryParse(json['rating']['rate'].toString()) ?? 0.0
          : 0.0,
      ratingCount: json['rating']?['count'] != null
          ? int.tryParse(json['rating']['count'].toString()) ?? 0
          : 0,
    );
  }
}
