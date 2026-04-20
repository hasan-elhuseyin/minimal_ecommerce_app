import 'product.dart';

/// CartItem combines a product with the selected quantity.
///
/// This small model keeps cart calculations readable in the UI.
class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  double get subtotal => product.price * quantity;

  /// Creates an updated copy without changing the original object.
  CartItem copyWith({Product? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
