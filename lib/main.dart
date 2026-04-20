import 'package:flutter/material.dart';

import 'models/cart_item.dart';
import 'models/product.dart';
import 'screens/main_navigation_screen.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const MinimalECommerceApp());
}

/// The root widget holds the app-wide memory state.
///
/// For a beginner project this is easier to understand than external state
/// management packages. Favorites and cart items reset when the app restarts,
/// exactly as requested.
class MinimalECommerceApp extends StatefulWidget {
  const MinimalECommerceApp({super.key});

  @override
  State<MinimalECommerceApp> createState() => _MinimalECommerceAppState();
}

class _MinimalECommerceAppState extends State<MinimalECommerceApp> {
  bool _showWelcomeScreen = true;

  /// Favorite products are stored by id so lookup is quick and simple.
  final Set<int> _favoriteProductIds = {};

  /// Cart items are stored by product id so quantity updates are easy.
  final Map<int, CartItem> _cartItems = {};

  int get _cartItemCount {
    return _cartItems.values.fold(0, (sum, item) => sum + item.quantity);
  }

  void _startShopping() {
    setState(() {
      _showWelcomeScreen = false;
    });
  }

  /// Adds or removes a product from favorites using only local memory.
  void _toggleFavorite(Product product) {
    setState(() {
      if (_favoriteProductIds.contains(product.id)) {
        _favoriteProductIds.remove(product.id);
      } else {
        _favoriteProductIds.add(product.id);
      }
    });
  }

  /// Adds the selected product to the cart.
  ///
  /// If the product already exists, only its quantity increases.
  void _addToCart(Product product) {
    setState(() {
      final existingItem = _cartItems[product.id];

      if (existingItem == null) {
        _cartItems[product.id] = CartItem(product: product, quantity: 1);
      } else {
        _cartItems[product.id] = existingItem.copyWith(
          quantity: existingItem.quantity + 1,
        );
      }
    });
  }

  void _increaseCartQuantity(Product product) {
    final existingItem = _cartItems[product.id];
    if (existingItem == null) return;

    setState(() {
      _cartItems[product.id] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
    });
  }

  /// Decreases quantity, then removes the item when quantity reaches zero.
  void _decreaseCartQuantity(Product product) {
    final existingItem = _cartItems[product.id];
    if (existingItem == null) return;

    setState(() {
      if (existingItem.quantity <= 1) {
        _cartItems.remove(product.id);
      } else {
        _cartItems[product.id] = existingItem.copyWith(
          quantity: existingItem.quantity - 1,
        );
      }
    });
  }

  void _removeFromCart(Product product) {
    setState(() {
      _cartItems.remove(product.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Minimal E-Commerce App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E7A73),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Color(0xFFF7F8FA),
          foregroundColor: Color(0xFF111827),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1.5,
          margin: EdgeInsets.zero,
          shadowColor: Colors.black.withValues(alpha: 0.08),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
      home: _showWelcomeScreen
          ? WelcomeScreen(onStartShopping: _startShopping)
          : MainNavigationScreen(
              favoriteProductIds: _favoriteProductIds,
              cartItems: _cartItems,
              cartItemCount: _cartItemCount,
              onToggleFavorite: _toggleFavorite,
              onAddToCart: _addToCart,
              onIncreaseQuantity: _increaseCartQuantity,
              onDecreaseQuantity: _decreaseCartQuantity,
              onRemoveFromCart: _removeFromCart,
            ),
    );
  }
}
