import 'package:flutter/material.dart';

/// Horizontal category chips used to filter products by category.
class CategoryFilterWidget extends StatelessWidget {
  const CategoryFilterWidget({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length + 1,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final bool isAllChip = index == 0;
          final category = isAllChip ? null : categories[index - 1];
          final label = isAllChip ? 'All' : _formatCategoryName(category!);
          final isSelected = selectedCategory == category;

          return FilterChip(
            label: Text(label),
            selected: isSelected,
            onSelected: (_) => onCategorySelected(category),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          );
        },
      ),
    );
  }

  String _formatCategoryName(String category) {
    return category
        .split('-')
        .map((word) {
          if (word.isEmpty) return word;
          return '${word[0].toUpperCase()}${word.substring(1)}';
        })
        .join(' ');
  }
}
