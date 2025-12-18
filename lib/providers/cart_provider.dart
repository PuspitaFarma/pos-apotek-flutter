import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/database_service.dart';

class CartProvider with ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.subtotal);

  double get totalDiscount =>
      _items.fold(0, (sum, item) => sum + item.discount);

  double get total => subtotal - totalDiscount;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  void addItem(Product product, int quantity) {
    final existingIndex =
        _items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void removeItem(String cartItemId) {
    _items.removeWhere((item) => item.id == cartItemId);
    notifyListeners();
  }

  void updateQuantity(String cartItemId, int quantity) {
    final item = _items.firstWhere((item) => item.id == cartItemId);
    if (quantity <= 0) {
      removeItem(cartItemId);
    } else {
      item.quantity = quantity;
      notifyListeners();
    }
  }

  void updateDiscount(String cartItemId, double percentage) {
    final item = _items.firstWhere((item) => item.id == cartItemId);
    item.discountPercentage = percentage;
    notifyListeners();
  }

  Future<void> checkout(
    PaymentMethod method,
    double paidAmount, {
    String? notes,
  }) async {
    if (_items.isEmpty) return;

    final change = paidAmount - total;
    final sale = Sale(
      items: _items,
      totalAmount: total,
      paidAmount: paidAmount,
      change: change,
      paymentMethod: method,
      notes: notes,
    );

    await _db.saveSale(sale);
    _items.clear();
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool get isEmpty => _items.isEmpty;
}
