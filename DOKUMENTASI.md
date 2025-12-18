# Aplikasi Apotek POS - Pharmacy Point of Sale System

Aplikasi lengkap untuk mengelola apotek dengan sistem point of sale (POS) yang mudah digunakan, memiliki arsitektur yang sistematis dan mudah untuk dipelihara.

## Fitur Utama

### 1. 🏠 Dashboard (Home Screen)
- **Statistik Real-time**: Menampilkan penjualan hari ini, total penjualan, jumlah transaksi, dan total produk
- **Monitor Stok**: Notifikasi untuk produk dengan stok rendah (< 10 unit)
- **Menu Cepat**: Akses cepat ke semua fitur utama aplikasi

### 2. 🛒 Sistem Penjualan (POS Screen)
- **Pencarian Produk**: Pencarian real-time berdasarkan nama atau kode produk
- **Filter Kategori**: Produk dapat disaring berdasarkan kategori
- **Keranjang Belanja**: Menampilkan item yang dipilih dengan jumlah dan harga
- **Manajemen Diskon**: Dapat memberikan diskon per item
- **Multiple Metode Pembayaran**: Tunai, Kartu, Transfer
- **Perhitungan Kembalian**: Otomatis menghitung kembalian
- **Receipt**: Konfirmasi transaksi berhasil

### 3. 📦 Manajemen Inventori (Inventory Screen)
- **Tambah Produk**: Form lengkap untuk menambah produk baru
- **Edit Produk**: Ubah informasi produk (nama, harga, stok, kategori)
- **Hapus Produk**: Menghapus produk yang tidak digunakan
- **Pencarian**: Cari produk dengan cepat
- **Kategori Produk**: Organisasi produk berdasarkan kategori

### 4. 📊 Laporan (Reports Screen)
- **Ringkasan Penjualan**: Total pendapatan, jumlah transaksi, nilai inventori
- **Riwayat Penjualan**: List penjualan terbaru dengan detail
- **Monitor Stok Rendah**: Produk yang perlu dipesan ulang

## Struktur Proyek

```
lib/
├── main.dart                    # Entry point aplikasi
├── config/
│   ├── theme.dart              # Konfigurasi tema Material 3
│   └── constants.dart          # Konstanta aplikasi (kategori, unit, routes)
├── models/
│   ├── product.dart            # Model untuk produk
│   ├── cart_item.dart          # Model untuk item keranjang
│   ├── sale.dart               # Model untuk transaksi penjualan
│   └── models.dart             # Export semua models
├── services/
│   ├── database_service.dart   # Service untuk database SQLite
│   └── services.dart           # Export semua services
├── providers/
│   ├── product_provider.dart   # State management untuk produk
│   ├── cart_provider.dart      # State management untuk keranjang
│   ├── sales_provider.dart     # State management untuk penjualan
│   └── services.dart           # Export semua providers (termasuk services)
├── screens/
│   ├── home_screen.dart        # Dashboard utama
│   ├── pos_screen.dart         # Sistem penjualan
│   ├── inventory_screen.dart   # Manajemen inventori
│   ├── reports_screen.dart     # Laporan penjualan
│   └── screens.dart            # Export semua screens
├── widgets/
│   ├── buttons.dart            # Komponen button reusable
│   ├── cards.dart              # Komponen card untuk tampilan data
│   ├── common_widgets.dart     # Widget umum (AppBar, EmptyState, Loading)
│   └── widgets.dart            # Export semua widgets
└── utils/
    └── formatters.dart         # Utility untuk format currency, date, text styles
```

## Teknologi yang Digunakan

- **Flutter**: Framework UI utama
- **Provider**: State management
- **SQLite**: Database lokal (sqflite)
- **UUID**: Generate ID unik untuk setiap data
- **Intl**: Internasionalisasi untuk format tanggal dan mata uang

## Panduan Instalasi

### Prerequisites
- Flutter SDK v3.9.2 atau lebih baru
- Dart SDK v3.9.2 atau lebih baru
- Android Studio atau VS Code

### Langkah Instalasi

1. **Clone atau buka project**
```bash
cd /path/to/apotek
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run aplikasi**
```bash
flutter run
```

## Panduan Penggunaan

### Menambah Produk
1. Buka menu **Inventori**
2. Klik tombol **+** di AppBar
3. Isi semua field (nama, kode, kategori, unit, stok, harga)
4. Klik **Tambah**

### Melakukan Penjualan
1. Buka menu **Penjualan**
2. Cari atau pilih produk dari grid
3. Tentukan jumlah pembelian
4. Produk akan ditambahkan ke keranjang
5. Klik **Checkout** untuk menyelesaikan transaksi
6. Pilih metode pembayaran dan masukkan jumlah uang
7. Transaksi selesai

### Melihat Laporan
1. Buka menu **Laporan**
2. Lihat statistik penjualan hari ini
3. Scroll untuk melihat riwayat penjualan dan produk stok rendah

## Fitur Keamanan & Validasi

- ✅ Validasi input untuk setiap form
- ✅ Pencegahan penambahan produk dengan kode duplikat
- ✅ Verifikasi stok sebelum penjualan
- ✅ Konfirmasi untuk penghapusan data penting
- ✅ Format mata uang sesuai locale Indonesia

## Pemeliharaan Kode

### Struktur Mudah Dipelihara
- **Separation of Concerns**: Setiap komponen memiliki tanggung jawab spesifik
- **Reusable Widgets**: Komponen UI dapat digunakan kembali
- **Centralized State**: State management terpusat dengan Provider
- **Database Service**: Semua operasi database terisolasi

### Cara Menambah Fitur

#### Menambah Model Baru
1. Buat file di `lib/models/`
2. Extend dengan Model dasar jika perlu
3. Implementasi `toMap()` dan `fromMap()`
4. Export di `lib/models/models.dart`

#### Menambah Provider Baru
1. Buat file di `lib/providers/`
2. Extend `ChangeNotifier`
3. Implementasi method-method yang diperlukan
4. Add ke `MultiProvider` di `main.dart`

#### Menambah Screen Baru
1. Buat file di `lib/screens/`
2. Buat Stateful/Stateless Widget
3. Add route di `main.dart`
4. Export di `lib/screens/screens.dart`

## Database Schema

### Tabel: products
| Kolom | Tipe | Deskripsi |
|-------|------|-----------|
| id | TEXT | Primary Key (UUID) |
| name | TEXT | Nama produk |
| code | TEXT | Kode unik produk |
| category | TEXT | Kategori produk |
| quantity | INTEGER | Stok produk |
| buyPrice | REAL | Harga beli |
| sellPrice | REAL | Harga jual |
| unit | TEXT | Unit satuan |
| createdAt | TEXT | Tanggal dibuat (ISO 8601) |
| updatedAt | TEXT | Tanggal diupdate (ISO 8601) |

### Tabel: sales
| Kolom | Tipe | Deskripsi |
|-------|------|-----------|
| id | TEXT | Primary Key (UUID) |
| items | TEXT | Detail item (JSON) |
| totalAmount | REAL | Total harga |
| paidAmount | REAL | Jumlah dibayar |
| change | REAL | Kembalian |
| paymentMethod | TEXT | Metode pembayaran |
| createdAt | TEXT | Waktu transaksi |
| notes | TEXT | Catatan (opsional) |

## Tips Pengembangan

1. **Menambah Kategori**: Update `AppConstants.defaultCategories` di `lib/config/constants.dart`
2. **Mengubah Tema**: Ubah warna di `lib/config/theme.dart`
3. **Format Tanggal**: Gunakan `DateFormatter` dari `lib/utils/formatters.dart`
4. **Format Currency**: Gunakan `CurrencyFormatter` untuk konsistensi

## Troubleshooting

### Error: "Database already exists"
- Hapus aplikasi dan install ulang, atau clear app data

### Produk tidak muncul di POS
- Pastikan produk sudah ditambahkan di Inventori
- Refresh dengan menarik halaman ke bawah

### Error State Management
- Pastikan `MultiProvider` sudah dijalankan di `main.dart`
- Gunakan `context.read()` untuk mengakses provider dari event handler

## Konektivitas & Ekspor Fitur

Aplikasi dapat dikembangkan dengan menambahkan:
- ✨ Export data ke Excel/PDF
- 🌐 Cloud sync untuk multiple device
- 📱 Mobile app tambahan untuk cashier
- 💼 Integrasi dengan sistem akuntansi
- 🔔 Notifikasi otomatis untuk stok rendah

## Lisensi

Proyek ini bebas digunakan untuk keperluan komersial maupun non-komersial.

## Support

Untuk pertanyaan atau bug report, silakan hubungi tim development.

---

**Dibuat dengan ❤️ untuk memudahkan pengelolaan apotek**
