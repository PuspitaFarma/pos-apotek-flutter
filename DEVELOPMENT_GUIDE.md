# Development Guide - Panduan Pengembangan Aplikasi Apotek POS

## Panduan Cepat untuk Developer

### 1. Setup Awal Setelah Clone
```bash
# Masuk ke direktori project
cd apotek

# Download dependencies
flutter pub get

# Clean build
flutter clean

# Run aplikasi
flutter run
```

### 2. Struktur Folder dan Tanggung Jawab

#### `/lib/config` - Konfigurasi Aplikasi
- **theme.dart**: Semua tema, warna, dan style Material 3
- **constants.dart**: Konstanta global seperti routes, kategori, units

**Kapan memodifikasi**:
- Mengubah warna brand
- Menambah kategori baru
- Menambah unit pengukuran baru

#### `/lib/models` - Data Models
- **product.dart**: Model untuk produk farmasi
- **cart_item.dart**: Model untuk item dalam keranjang belanja
- **sale.dart**: Model untuk transaksi penjualan

**Kapan memodifikasi**:
- Menambah field baru ke produk (misal: exp date, supplier)
- Mengubah struktur data

#### `/lib/services` - Business Logic & Database
- **database_service.dart**: Semua operasi database SQLite

**Kapan memodifikasi**:
- Menambah query database baru
- Mengoptimalkan query
- Menambah tabel baru

#### `/lib/providers` - State Management
- **product_provider.dart**: State untuk manajemen produk
- **cart_provider.dart**: State untuk keranjang belanja
- **sales_provider.dart**: State untuk riwayat penjualan

**Kapan memodifikasi**:
- Menambah method baru untuk state
- Menambah computed property
- Mengubah logika state

#### `/lib/screens` - UI Screens
- **home_screen.dart**: Dashboard utama
- **pos_screen.dart**: Sistem penjualan
- **inventory_screen.dart**: Manajemen stok
- **reports_screen.dart**: Laporan penjualan

**Kapan memodifikasi**:
- Menambah UI/layout baru
- Mengubah user experience
- Menambah screen baru

#### `/lib/widgets` - Reusable UI Components
- **buttons.dart**: Komponen tombol
- **cards.dart**: Komponen card untuk data
- **common_widgets.dart**: Widget umum

**Kapan memodifikasi**:
- Membuat komponen UI yang bisa digunakan ulang
- Menambah style button baru
- Membuat custom widget

#### `/lib/utils` - Utility Functions
- **formatters.dart**: Format mata uang, tanggal, text styles

**Kapan memodifikasi**:
- Mengubah format tamilan (misal: Rp vs $)
- Menambah text style baru

### 3. Workflow Menambah Fitur Baru

#### Contoh: Menambah Fitur "Supplier Management"

**Step 1: Buat Model**
```dart
// lib/models/supplier.dart
class Supplier {
  final String id;
  final String name;
  final String phone;
  final String address;
  // ... fields lainnya
}
```

**Step 2: Update Database**
```dart
// lib/services/database_service.dart
Future<void> _initializeDB() async {
  // Tambah table suppliers di onCreate
  await db.execute('''
    CREATE TABLE suppliers (...)
  ''');
}

// Tambah methods
Future<void> addSupplier(Supplier supplier) async { ... }
Future<List<Supplier>> getSuppliers() async { ... }
```

**Step 3: Buat Provider**
```dart
// lib/providers/supplier_provider.dart
class SupplierProvider with ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  List<Supplier> _suppliers = [];
  
  Future<void> loadSuppliers() async {
    _suppliers = await _db.getSuppliers();
    notifyListeners();
  }
  // ... methods lainnya
}
```

**Step 4: Buat Screen**
```dart
// lib/screens/supplier_screen.dart
class SupplierScreen extends StatefulWidget { ... }
```

**Step 5: Add Provider ke main.dart**
```dart
MultiProvider(
  providers: [
    // ... existing
    ChangeNotifierProvider(create: (_) => SupplierProvider()),
  ],
)
```

**Step 6: Add Route**
```dart
routes: {
  // ... existing
  '/suppliers': (context) => const SupplierScreen(),
}
```

### 4. Best Practices

#### State Management
```dart
// ✅ BAIK: Gunakan context.read() untuk method
onPressed: () {
  context.read<ProductProvider>().addProduct(product);
}

// ✅ BAIK: Gunakan Consumer untuk UI yang reactive
Consumer<ProductProvider>(
  builder: (context, productProvider, _) {
    return Text(productProvider.products.length.toString());
  },
)

// ❌ HINDARI: Jangan rebuild seluruh screen untuk 1 state
onPressed: () => setState(() { _products = getProducts(); })
```

#### Database Queries
```dart
// ✅ BAIK: Gunakan parameterized queries
Future<Product?> getProductByCode(String code) async {
  final result = await db.query(
    'products',
    where: 'code = ?',
    whereArgs: [code], // Prevent SQL injection
  );
}

// ❌ HINDARI: String concatenation untuk SQL
String query = "SELECT * FROM products WHERE code = '$code'"; // SQL Injection!
```

#### UI Components
```dart
// ✅ BAIK: Extract ke reusable widget
class ProductCard extends StatelessWidget {
  final Product product;
  
  const ProductCard(this.product);
  
  @override
  Widget build(BuildContext context) { ... }
}

// ❌ HINDARI: Build UI langsung di method
Widget buildProductCard(Product product) {
  return Card( ... ); // Sulit untuk maintenance
}
```

#### Error Handling
```dart
// ✅ BAIK: Handle error dengan graceful
try {
  await productProvider.addProduct(product);
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Berhasil ditambahkan')),
  );
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
  );
}

// ❌ HINDARI: Silent fail
await productProvider.addProduct(product);
```

### 5. Testing Lokal

#### Run dengan Device Tertentu
```bash
# List available devices
flutter devices

# Run di device spesifik
flutter run -d <device_id>

# Run web (jika sudah enabled)
flutter run -d chrome

# Run dengan hot reload
flutter run

# Run dengan hot restart
flutter run -t lib/main.dart
```

#### Debug Mode
```bash
# Run dengan debugging
flutter run --debug

# Run dengan profiling
flutter run --profile

# Run dengan release
flutter run --release
```

### 6. Common Issues & Solutions

#### Issue: "No widget found with this name"
**Penyebab**: Widget belum di-export atau import salah
**Solusi**: Pastikan file di-export di `lib/screens/screens.dart` atau import langsung

#### Issue: "Provider not found"
**Penyebab**: Provider belum didaftarkan di MultiProvider
**Solusi**: Tambahkan ke `MultiProvider` di main.dart

#### Issue: "Database exception"
**Penyebab**: Skema database tidak sesuai
**Solusi**: Hapus aplikasi, install ulang, atau migrate database

#### Issue: "State not updating"
**Penyebab**: Lupa call notifyListeners()
**Solusi**: Pastikan semua method memanggil notifyListeners() setelah perubahan state

### 7. Git Workflow

```bash
# Buat branch baru untuk fitur
git checkout -b feature/nama-fitur

# Lakukan perubahan
# ... edit files ...

# Commit dengan message yang jelas
git commit -m "feat: menambah fitur supplier management"

# Push ke repository
git push origin feature/nama-fitur

# Buat Pull Request untuk review
```

### 8. Optimization Tips

#### Performance
- Gunakan `const` untuk widget yang tidak berubah
- Gunakan `ListView.builder` untuk list panjang
- Lazy load data jika perlu
- Cache data yang sering diakses

#### Memory
- Dispose resources yang tidak digunakan
- Gunakan `WeakReference` untuk listener
- Hindari memory leak dengan correct Provider cleanup

#### UI Responsiveness
- Pindahkan heavy computation ke background
- Gunakan `Future.microtask` untuk deferred loading
- Show loading indicator saat data sedang diproses

### 9. Convention & Naming

#### Penamaan File
```
✅ product_provider.dart
❌ ProductProvider.dart
❌ product_prov.dart

✅ home_screen.dart
❌ HomeScreen.dart
```

#### Penamaan Class
```
✅ class ProductProvider { }
❌ class productProvider { }
❌ class Product_Provider { }
```

#### Penamaan Variable
```
✅ final productProvider = ProductProvider();
❌ final ProductProvider = ProductProvider();
❌ final _productProvider = ProductProvider();
```

### 10. Dokumentasi Kode

```dart
/// Menambahkan produk baru ke database
/// 
/// Parameter:
/// - product: Objek Product yang akan disimpan
/// 
/// Throws:
/// - DatabaseException jika kode produk sudah ada
/// 
/// Contoh:
/// ```dart
/// final product = Product(name: 'Paracetamol', ...);
/// await productProvider.addProduct(product);
/// ```
Future<void> addProduct(Product product) async {
  try {
    await _db.addProduct(product);
    _products.add(product);
    notifyListeners();
  } catch (e) {
    debugPrint('Error adding product: $e');
    rethrow;
  }
}
```

---

## Sumber Daya Tambahan

- [Flutter Documentation](https://flutter.dev/docs)
- [Provider Documentation](https://pub.dev/packages/provider)
- [SQLite Best Practices](https://www.sqlite.org/bestpractice.html)
- [Material Design 3](https://m3.material.io)

---

**Last Updated**: December 2024
**Version**: 1.0.0
