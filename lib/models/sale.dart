import 'package:uuid/uuid.dart';
import 'cart_item.dart';

enum PaymentMethod { cash, card, transfer }

class Sale {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final double paidAmount;
  final double change;
  final PaymentMethod paymentMethod;
  final DateTime createdAt;
  final String? notes;

  Sale({
    String? id,
    required this.items,
    required this.totalAmount,
    required this.paidAmount,
    required this.change,
    required this.paymentMethod,
    DateTime? createdAt,
    this.notes,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'items': items.map((e) => e.toMap()).toList(),
      'totalAmount': totalAmount,
      'paidAmount': paidAmount,
      'change': change,
      'paymentMethod': paymentMethod.name,
      'createdAt': createdAt.toIso8601String(),
      'notes': notes,
    };
  }
}
