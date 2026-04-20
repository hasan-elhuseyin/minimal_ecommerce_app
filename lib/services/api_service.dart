import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

/// ApiService contains all network code for the app.
///
/// Separating API calls from screens keeps the UI beginner-friendly and easier
/// to test or explain during a presentation.
class ApiService {
  static const String _productsUrl = 'https://dummyjson.com/products';

  /// Fetches products from DummyJSON and converts them into Product objects.
  Future<List<Product>> fetchProducts() async {
    final uri = Uri.parse(_productsUrl);
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load products. Please try again.');
    }

    final Map<String, dynamic> decodedData = jsonDecode(response.body);
    final List<dynamic> productsJson = decodedData['products'] ?? [];

    return productsJson
        .map((productJson) => Product.fromJson(productJson))
        .toList();
  }
}
