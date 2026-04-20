import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';

/// MainNavigationScreen keeps the bottom navigation bar and shared product API
/// future in one place.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({
    super.key,
    required this.favoriteProductIds,
    required this.cartItems,
    required this.cartItemCount,
    required this.onToggleFavorite,
    required this.onAddToCart,
    required this.onIncreaseQuantity,
    required this.onDecreaseQuantity,
    required this.onRemoveFromCart,
  });

  final Set<int> favoriteProductIds;
  final Map<int, CartItem> cartItems;
  final int cartItemCount;
  final void Function(Product product) onToggleFavorite;
  final void Function(Product product) onAddToCart;
  final void Function(Product product) onIncreaseQuantity;
  final void Function(Product product) onDecreaseQuantity;
  final void Function(Product product) onRemoveFromCart;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Product>> _productsFuture;
  int _selectedIndex = 0;

  final List<String> _titles = const ['Home', 'Favorites', 'Cart'];

  @override
  void initState() {
    super.initState();
    _productsFuture = _apiService.fetchProducts();
  }

  /// Creates a new Future so FutureBuilder tries the API request again.
  void _retryFetchingProducts() {
    setState(() {
      _productsFuture = _apiService.fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        productsFuture: _productsFuture,
        favoriteProductIds: widget.favoriteProductIds,
        onRetry: _retryFetchingProducts,
        onToggleFavorite: widget.onToggleFavorite,
        onAddToCart: widget.onAddToCart,
      ),
      FavoritesScreen(
        productsFuture: _productsFuture,
        favoriteProductIds: widget.favoriteProductIds,
        onRetry: _retryFetchingProducts,
        onToggleFavorite: widget.onToggleFavorite,
        onAddToCart: widget.onAddToCart,
      ),
      CartScreen(
        cartItems: widget.cartItems.values.toList(),
        onIncreaseQuantity: widget.onIncreaseQuantity,
        onDecreaseQuantity: widget.onDecreaseQuantity,
        onRemoveFromCart: widget.onRemoveFromCart,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: widget.cartItemCount > 0,
              label: Text(widget.cartItemCount.toString()),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: widget.cartItemCount > 0,
              label: Text(widget.cartItemCount.toString()),
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
