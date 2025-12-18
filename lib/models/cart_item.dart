import 'package:uuid/uuid.dart';
import 'product.dart';

class CartItem {
  final String id;
  final Product product;
  int quantity;
  double discountPercentage;

  CartItem({
    String? id,
    required this.product,
    required this.quantity,
    this.discountPercentage = 0,
  }) : id = id ?? const Uuid().v4();

  double get subtotal => product.sellPrice * quantity;
  double get discount => subtotal * (discountPercentage / 100);
  double get total => subtotal - discount;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': product.id,
      'quantity': quantity,
      'discountPercentage': discountPercentage,
    };
  }
}
