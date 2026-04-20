import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/category_filter_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/loading_state_widget.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/sort_dropdown_widget.dart';
import 'product_detail_screen.dart';

/// HomeScreen loads products and lets the user search, filter, and sort them.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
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

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchText = '';
  String? _selectedCategory;
  ProductSortOption _selectedSortOption = ProductSortOption.none;

  /// Applies search, category filter, and sorting in a readable order.
  List<Product> _filterAndSortProducts(List<Product> products) {
    final normalizedSearch = _searchText.trim().toLowerCase();

    final filteredProducts = products.where((product) {
      final matchesSearch = product.title.toLowerCase().contains(
        normalizedSearch,
      );
      final matchesCategory =
          _selectedCategory == null || product.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    switch (_selectedSortOption) {
      case ProductSortOption.priceLowToHigh:
        filteredProducts.sort((a, b) => a.price.compareTo(b.price));
      case ProductSortOption.priceHighToLow:
        filteredProducts.sort((a, b) => b.price.compareTo(a.price));
      case ProductSortOption.ratingHighToLow:
        filteredProducts.sort((a, b) => b.rating.compareTo(a.rating));
      case ProductSortOption.none:
        break;
    }

    return filteredProducts;
  }

  void _openProductDetail(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          product: product,
          isFavorite: widget.favoriteProductIds.contains(product.id),
          onToggleFavorite: widget.onToggleFavorite,
          onAddToCart: widget.onAddToCart,
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Product>>(
      future: widget.productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingStateWidget(message: 'Loading products...');
        }

        if (snapshot.hasError) {
          return ErrorStateWidget(
            message: 'Products could not be loaded.',
            onRetry: widget.onRetry,
          );
        }

        final products = snapshot.data ?? [];
        final categories = products.map((product) => product.category).toSet()
          ..remove('');
        final sortedCategories = categories.toList()..sort();
        final visibleProducts = _filterAndSortProducts(products);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                children: [
                  SearchBarWidget(
                    hintText: 'Search products',
                    onChanged: (value) {
                      setState(() {
                        _searchText = value;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  CategoryFilterWidget(
                    categories: sortedCategories,
                    selectedCategory: _selectedCategory,
                    onCategorySelected: (category) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  SortDropdownWidget(
                    selectedOption: _selectedSortOption,
                    onChanged: (option) {
                      setState(() {
                        _selectedSortOption = option;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: visibleProducts.isEmpty
                  ? const EmptyStateWidget(
                      icon: Icons.search_off,
                      title: 'No products found',
                      message: 'Try a different search or category.',
                    )
                  : _ProductGrid(
                      products: visibleProducts,
                      favoriteProductIds: widget.favoriteProductIds,
                      onTapProduct: _openProductDetail,
                      onToggleFavorite: (product) {
                        widget.onToggleFavorite(product);
                        _showSnackBar(
                          widget.favoriteProductIds.contains(product.id)
                              ? 'Removed from favorites'
                              : 'Added to favorites',
                        );
                      },
                      onAddToCart: (product) {
                        widget.onAddToCart(product);
                        _showSnackBar('Added to cart');
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

/// Responsive grid used by HomeScreen.
class _ProductGrid extends StatelessWidget {
  const _ProductGrid({
    required this.products,
    required this.favoriteProductIds,
    required this.onTapProduct,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  final List<Product> products;
  final Set<int> favoriteProductIds;
  final void Function(Product product) onTapProduct;
  final void Function(Product product) onToggleFavorite;
  final void Function(Product product) onAddToCart;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 600 ? 3 : 2;

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.64,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemBuilder: (context, index) {
            final product = products[index];

            return ProductCard(
              product: product,
              isFavorite: favoriteProductIds.contains(product.id),
              onTap: () => onTapProduct(product),
              onFavoriteTap: () => onToggleFavorite(product),
              onCartTap: () => onAddToCart(product),
            );
          },
        );
      },
    );
  }
}
