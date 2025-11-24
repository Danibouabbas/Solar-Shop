// FILE: lib/models/product.dart

class Product {
  final String title;
  final double price;
  final String description;
  final String imageUrl;
  final String category;

  Product({
    required this.title,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.category,
  });
}