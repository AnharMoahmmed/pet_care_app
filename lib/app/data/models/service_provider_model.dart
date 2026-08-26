class ServiceProviderModel {
  final String id;
  final String name;
  final String title;
  final String category; // Veterinary, Grooming, Boarding
  final double rating;
  final int reviewCount;
  final String distance;
  final String price;
  final String hours;
  final String imageUrl;
  final String description;
  final bool isRecommended;
  final String recommendedFor;

  ServiceProviderModel({
    required this.id,
    required this.name,
    required this.title,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.distance,
    required this.price,
    required this.hours,
    required this.imageUrl,
    required this.description,
    this.isRecommended = false,
    this.recommendedFor = 'General Care',
  });
}
