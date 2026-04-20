import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/loading_state_widget.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

/// FavoritesScreen displays products saved in the local favorites set.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.productsFuture,
    required this.favoriteProductIds,
    required this.onRetry,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  final Future<List<Product>> productsFuture;
  final Set<int> favoriteProductIds;
  final VoidCallback onRetry;
  final void Function(Product product) onToggleFavorite;
  final void Function(Product product) onAddToCart;

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openProductDetail(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          product: product,
          isFavorite: favoriteProductIds.contains(product.id),
          onToggleFavorite: onToggleFavorite,
          onAddToCart: onAddToCart,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (favoriteProductIds.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.favorite_border,
        title: 'No favorites yet',
        message: 'Tap the heart icon on any product to save it here.',
      );
    }

    return FutureBuilder<List<Product>>(
      future: productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingStateWidget(message: 'Loading favorites...');
        }

        if (snapshot.hasError) {
          return ErrorStateWidget(
            message: 'Favorites could not be loaded.',
            onRetry: onRetry,
          );
        }

        final products = snapshot.data ?? [];
        final favoriteProducts = products
            .where((product) => favoriteProductIds.contains(product.id))
            .toList();

        if (favoriteProducts.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.favorite_border,
            title: 'No favorites found',
            message: 'The saved products are no longer in the product list.',
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 600 ? 3 : 2;

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoriteProducts.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: 0.64,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
              ),
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];

                return ProductCard(
                  product: product,
                  isFavorite: true,
                  onTap: () => _openProductDetail(context, product),
                  onFavoriteTap: () {
                    onToggleFavorite(product);
                    _showSnackBar(context, 'Removed from favorites');
                  },
                  onCartTap: () {
                    onAddToCart(product);
                    _showSnackBar(context, 'Added to cart');
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
