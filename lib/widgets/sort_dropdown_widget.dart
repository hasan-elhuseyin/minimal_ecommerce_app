import 'package:flutter/material.dart';

/// Sort options shown on the home screen.
enum ProductSortOption { none, priceLowToHigh, priceHighToLow, ratingHighToLow }

extension ProductSortOptionLabel on ProductSortOption {
  String get label {
    switch (this) {
      case ProductSortOption.none:
        return 'Default';
      case ProductSortOption.priceLowToHigh:
        return 'Price low to high';
      case ProductSortOption.priceHighToLow:
        return 'Price high to low';
      case ProductSortOption.ratingHighToLow:
        return 'Rating high to low';
    }
  }
}

/// Dropdown widget for choosing the current product sort rule.
class SortDropdownWidget extends StatelessWidget {
  const SortDropdownWidget({
    super.key,
    required this.selectedOption,
    required this.onChanged,
  });

  final ProductSortOption selectedOption;
  final ValueChanged<ProductSortOption> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.sort, size: 20),
        const SizedBox(width: 8),
        const Text('Sort', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(width: 12),
        Expanded(
          child: DropdownButtonFormField<ProductSortOption>(
            initialValue: selectedOption,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 12),
            ),
            items: ProductSortOption.values.map((option) {
              return DropdownMenuItem(value: option, child: Text(option.label));
            }).toList(),
            onChanged: (option) {
              if (option != null) {
                onChanged(option);
              }
            },
          ),
        ),
      ],
    );
  }
}
