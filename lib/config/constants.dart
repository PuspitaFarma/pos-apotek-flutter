import 'package:intl/intl.dart';

class AppConstants {
  // Routes
  static const homeRoute = '/';
  static const posRoute = '/pos';
  static const inventoryRoute = '/inventory';
  static const reportsRoute = '/reports';
  static const settingsRoute = '/settings';

  // Number formats
  static final currencyFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
  );

  static final percentFormat = NumberFormat.percentPattern();

  // Default categories
  static const defaultCategories = [
    'Obat Umum',
    'Obat Resep',
    'Vitamin',
    'Suplemen',
    'Kesehatan',
    'Perawatan Kulit',
    'Alat Medis',
    'Lainnya',
  ];

  // Units
  static const defaultUnits = [
    'Tablet',
    'Kapsul',
    'Botol',
    'Box',
    'Pcs',
    'Strip',
    'Tube',
    'Jar',
  ];
}
