// File ini berisi contoh data yang bisa digunakan untuk testing
// Copy-paste kode di bawah ke dalam method untuk load sample data

import 'package:apotek/models/models.dart';

// Sample Products Data untuk Testing
final List<Map<String, dynamic>> sampleProducts = [
  {
    'name': 'Paracetamol 500mg',
    'code': 'PAR-500',
    'category': 'Obat Umum',
    'quantity': 100,
    'buyPrice': 5000,
    'sellPrice': 8000,
    'unit': 'Tablet',
  },
  {
    'name': 'Aspirin 500mg',
    'code': 'ASP-500',
    'category': 'Obat Umum',
    'quantity': 75,
    'buyPrice': 3000,
    'sellPrice': 5000,
    'unit': 'Tablet',
  },
  {
    'name': 'Vitamin C 1000mg',
    'code': 'VIT-C-1000',
    'category': 'Vitamin',
    'quantity': 50,
    'buyPrice': 8000,
    'sellPrice': 12000,
    'unit': 'Tablet',
  },
  {
    'name': 'Multivitamin Forte',
    'code': 'MUL-FORTE',
    'category': 'Vitamin',
    'quantity': 30,
    'buyPrice': 15000,
    'sellPrice': 22000,
    'unit': 'Botol',
  },
  {
    'name': 'Antacid Tablets',
    'code': 'ANT-500',
    'category': 'Obat Umum',
    'quantity': 200,
    'buyPrice': 4000,
    'sellPrice': 6500,
    'unit': 'Tablet',
  },
  {
    'name': 'Probiotics Powder',
    'code': 'PROB-PWD',
    'category': 'Suplemen',
    'quantity': 25,
    'buyPrice': 20000,
    'sellPrice': 30000,
    'unit': 'Box',
  },
  {
    'name': 'Collagen Drink',
    'code': 'COL-DRK',
    'category': 'Suplemen',
    'quantity': 40,
    'buyPrice': 35000,
    'sellPrice': 50000,
    'unit': 'Box',
  },
  {
    'name': 'Face Mask',
    'code': 'MASK-FM',
    'category': 'Perawatan Kulit',
    'quantity': 60,
    'buyPrice': 12000,
    'sellPrice': 18000,
    'unit': 'Jar',
  },
  {
    'name': 'Hand Sanitizer',
    'code': 'SANS-HS',
    'category': 'Kesehatan',
    'quantity': 150,
    'buyPrice': 8000,
    'sellPrice': 12000,
    'unit': 'Botol',
  },
  {
    'name': 'Face Wash',
    'code': 'FW-GEL',
    'category': 'Perawatan Kulit',
    'quantity': 45,
    'buyPrice': 15000,
    'sellPrice': 22000,
    'unit': 'Tube',
  },
];

/// CARA MENGGUNAKAN SAMPLE DATA:
///
/// Option 1: Manual Add melalui UI
/// 1. Launch app
/// 2. Buka Inventori
/// 3. Tap "+"
/// 4. Manual input setiap produk dari list di atas
///
/// Option 2: Add melalui Code (Development)
/// 1. Buka lib/main.dart
/// 2. Di main() function, tambahkan:
///    ```dart
///    void main() async {
///      WidgetsFlutterBinding.ensureInitialized();
///      // Load sample data
///      await loadSampleData();
///      runApp(const MainApp());
///    }
///    
///    Future<void> loadSampleData() async {
///      final productProvider = ProductProvider();
///      for (var productData in sampleProducts) {
///        try {
///          final product = Product(
///            name: productData['name'],
///            code: productData['code'],
///            category: productData['category'],
///            quantity: productData['quantity'],
///            buyPrice: productData['buyPrice'],
///            sellPrice: productData['sellPrice'],
///            unit: productData['unit'],
///          );
///          await productProvider.addProduct(product);
///        } catch (e) {
///          print('Error adding sample product: $e');
///        }
///      }
///    }
///    ```
/// 3. Run aplikasi
/// 4. Semua sample products akan teradd otomatis
///
/// Option 3: Add satu persatu untuk Testing
/// Gunakan data di atas untuk manual entry testing

/// Helper function untuk generate sample product
Product generateSampleProduct(Map<String, dynamic> data) {
  return Product(
    name: data['name'] as String,
    code: data['code'] as String,
    category: data['category'] as String,
    quantity: data['quantity'] as int,
    buyPrice: (data['buyPrice'] as num).toDouble(),
    sellPrice: (data['sellPrice'] as num).toDouble(),
    unit: data['unit'] as String,
  );
}

/// Sample Transactions untuk Testing
/// Ini adalah contoh transaksi yang sudah terjadi
final List<Map<String, dynamic>> sampleTransactions = [
  {
    'items': 3, // quantity
    'amount': 24000, // total
    'paymentMethod': 'cash',
    'timestamp': 'today', // di-process
  },
  {
    'items': 5,
    'amount': 31000,
    'paymentMethod': 'card',
    'timestamp': 'yesterday',
  },
  {
    'items': 2,
    'amount': 16000,
    'paymentMethod': 'transfer',
    'timestamp': '2 days ago',
  },
];

/// TESTING SCENARIOS MENGGUNAKAN SAMPLE DATA:
///
/// Scenario 1: Complete Sale Flow
/// 1. Add sample products (Paracetamol & Aspirin)
/// 2. Buka POS
/// 3. Add 2x Paracetamol (16,000)
/// 4. Add 1x Aspirin (5,000)
/// 5. Total: 21,000
/// 6. Checkout dengan uang 25,000
/// 7. Kembalian: 4,000
/// 8. Verify transaksi di Reports
///
/// Scenario 2: Inventory Management
/// 1. Add 10 sample products
/// 2. Search produk dengan keyword berbeda
/// 3. Edit harga beberapa produk
/// 4. Delete beberapa produk
/// 5. Verify stok tracking
///
/// Scenario 3: Low Stock Alert
/// 1. Add produk dengan stok < 10 (e.g., Probiotics 25)
/// 2. Lihat di Home screen → Low stock alert
/// 3. Lihat di Reports → Low stock list
///
/// Scenario 4: Profit Calculation
/// 1. Paracetamol: Beli 5,000 / Jual 8,000 = Profit 3,000 per unit
/// 2. Sell 10 units = Profit 30,000
/// 3. Verify di inventory (profit margin display)
///
/// Scenario 5: Multiple Sales
/// 1. Perform 3-5 transactions dengan product berbeda
/// 2. Check Reports → total sales should accumulate
/// 3. Verify daily/monthly breakdown

/// TEST DATA SUMMARY:
/// ==================
/// Total Products: 10
/// Total Categories: 5 (Obat Umum, Vitamin, Suplemen, Perawatan Kulit, Kesehatan)
/// Price Range: 5,000 - 50,000
/// Stock Levels: 25 - 200 units
/// Mix of low stock (< 10) and high stock items

/// NOTES UNTUK TESTING:
/// - Modify quantities untuk test low stock alerts
/// - Modify prices untuk test profit calculations
/// - Add/remove items dari this list sesuai kebutuhan
/// - Gunakan untuk manual QA & regression testing
