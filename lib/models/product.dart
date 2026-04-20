/// Product represents one item returned by the DummyJSON products API.
///
/// Keeping the model in its own file makes the API data easier to understand
/// and keeps UI files focused only on presentation.
class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.thumbnail,
    required this.images,
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String thumbnail;
  final List<String> images;

  /// The API usually provides both thumbnail and images.
  /// This getter chooses the best available image for the UI.
  String get displayImage {
    if (thumbnail.isNotEmpty) return thumbnail;
    if (images.isNotEmpty) return images.first;
    return '';
  }

  /// Converts one JSON product object into a Dart Product object.
  ///
  /// The `as num?` casts allow both int and double values from JSON.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? 'Untitled Product',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? 'uncategorized',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      thumbnail: json['thumbnail']?.toString() ?? '',
      images: (json['images'] as List<dynamic>? ?? [])
          .map((image) => image.toString())
          .toList(),
    );
  }
}
