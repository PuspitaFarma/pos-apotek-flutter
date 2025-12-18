import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/database_service.dart';

class SalesProvider with ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  List<Sale> _sales = [];
  bool _isLoading = false;

  List<Sale> get sales => _sales;
  bool get isLoading => _isLoading;

  double get totalSales => _sales.fold(0, (sum, sale) => sum + sale.totalAmount);

  int get transactionCount => _sales.length;

  Future<void> loadSales() async {
    _isLoading = true;
    notifyListeners();
    try {
      _sales = await _db.getSales();
    } catch (e) {
      debugPrint('Error loading sales: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  double getDailySales(DateTime date) {
    return _sales
        .where((sale) =>
            sale.createdAt.year == date.year &&
            sale.createdAt.month == date.month &&
            sale.createdAt.day == date.day)
        .fold(0, (sum, sale) => sum + sale.totalAmount);
  }

  double getMonthlySales(int month, int year) {
    return _sales
        .where((sale) =>
            sale.createdAt.year == year && sale.createdAt.month == month)
        .fold(0, (sum, sale) => sum + sale.totalAmount);
  }
}
