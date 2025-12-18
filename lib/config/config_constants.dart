/// File Konfigurasi Umum untuk Aplikasi Apotek Puspita Farma
/// 
/// Gunakan file ini untuk mengatur behavior aplikasi tanpa perlu
/// memodifikasi banyak file yang tersebar.
library;

/// ============================================================
/// KONFIGURASI DATABASE
/// ============================================================

/// Nama database file
const String DATABASE_NAME = 'apotek.db';

/// Versi database (increment ketika ada schema changes)
const int DATABASE_VERSION = 1;

/// ============================================================
/// KONFIGURASI PENJUALAN
/// ============================================================

/// Diskon maksimal yang bisa diberikan (dalam persen)
const double MAX_DISCOUNT_PERCENTAGE = 50.0;

/// Metode pembayaran yang tersedia
const List<String> PAYMENT_METHODS = ['cash', 'card', 'transfer'];

/// ============================================================
/// KONFIGURASI INVENTORY
/// ============================================================

/// Threshold untuk stok rendah (dalam unit)
const int LOW_STOCK_THRESHOLD = 10;

/// Kategori produk default
const List<String> DEFAULT_CATEGORIES = [
  'Obat Umum',
  'Obat Resep',
  'Vitamin',
  'Suplemen',
  'Kesehatan',
  'Perawatan Kulit',
  'Alat Medis',
  'Lainnya',
];

/// Unit pengukuran default
const List<String> DEFAULT_UNITS = [
  'Tablet',
  'Kapsul',
  'Botol',
  'Box',
  'Pcs',
  'Strip',
  'Tube',
  'Jar',
];

/// ============================================================
/// KONFIGURASI UI
/// ============================================================

/// Ukuran font default
const double FONT_SIZE_SMALL = 12.0;
const double FONT_SIZE_MEDIUM = 14.0;
const double FONT_SIZE_LARGE = 16.0;
const double FONT_SIZE_XLARGE = 18.0;

/// Ukuran padding/margin default
const double PADDING_SMALL = 4.0;
const double PADDING_MEDIUM = 8.0;
const double PADDING_LARGE = 12.0;
const double PADDING_XLARGE = 16.0;

/// Radius border default
const double BORDER_RADIUS = 8.0;
const double BORDER_RADIUS_LARGE = 12.0;

/// ============================================================
/// KONFIGURASI PERFORMANCE
/// ============================================================

/// Jumlah item maksimal yang ditampilkan per halaman
const int ITEMS_PER_PAGE = 50;

/// Debounce time untuk search (dalam milliseconds)
const int SEARCH_DEBOUNCE_MS = 500;

/// Timeout untuk database query (dalam seconds)
const int DATABASE_TIMEOUT_SEC = 30;

/// ============================================================
/// KONFIGURASI FORMAT
/// ============================================================

/// Format tanggal
const String DATE_FORMAT = 'dd MMMM yyyy';

/// Format waktu
const String TIME_FORMAT = 'HH:mm';

/// Format tanggal dan waktu
const String DATETIME_FORMAT = 'dd MMMM yyyy HH:mm';

/// Format mata uang
const String CURRENCY_SYMBOL = 'Rp';
const String CURRENCY_LOCALE = 'id_ID';

/// ============================================================
/// KONFIGURASI FITUR
/// ============================================================

/// Enable/disable fitur tertentu
const bool ENABLE_AUTO_BACKUP = false;
const bool ENABLE_CLOUD_SYNC = false;
const bool ENABLE_MULTI_USER = false;

/// Interval auto backup (dalam minutes)
const int AUTO_BACKUP_INTERVAL = 60;

/// ============================================================
/// KONFIGURASI DEBUG
/// ============================================================

/// Enable debug logging
const bool DEBUG_LOGGING = true;

/// Enable database logging
const bool DEBUG_DATABASE = false;

/// Enable UI debug borders
const bool DEBUG_UI_BORDERS = false;

/// ============================================================
/// TIPS PENGGUNAAN
/// ============================================================

/*
Untuk menggunakan konfigurasi ini:

1. Import file ini di file yang membutuhkan:
   import 'config_constants.dart';

2. Gunakan konstanta:
   if (product.quantity < LOW_STOCK_THRESHOLD) {
     showWarning();
   }

3. Jika ingin mengubah value:
   - Cukup ubah value di file ini
   - Tidak perlu mengubah banyak file lain
   - Lebih mudah untuk maintenance

Contoh:
- Mengubah threshold stok rendah dari 10 menjadi 5
  - Cukup ubah: const int LOW_STOCK_THRESHOLD = 5;
  - Semua place yang menggunakan ini akan otomatis berubah

- Menambah kategori baru
  - Cukup tambah ke list DEFAULT_CATEGORIES
  - Akan otomatis muncul di dropdown

- Mengubah timeout database
  - Cukup ubah: const int DATABASE_TIMEOUT_SEC = 60;
*/
