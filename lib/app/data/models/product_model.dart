class ProductModel {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final String category;
  final String recommendedFor;
  final String description;

  ProductModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.category,
    required this.recommendedFor,
    required this.description,
  });
}
