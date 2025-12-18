# apotek

# Aplikasi Apotek POS - README

## 🏥 Apotek POS - Sistem Manajemen Farmasi Lengkap

Aplikasi mobile Flutter untuk mengelola apotek dengan sistem Point of Sale yang modern, mudah digunakan, dan mudah untuk dipelihara.

## ✨ Fitur Unggulan

### 1. Dashboard Interaktif
- 📊 Statistik real-time penjualan hari ini
- 🛍️ Total penjualan dan jumlah transaksi
- 📦 Monitoring stok produk
- ⚠️ Alert stok rendah

### 2. Sistem Penjualan (POS)
- 🔍 Pencarian produk real-time
- 🏷️ Filter berdasarkan kategori
- 🛒 Keranjang belanja dengan preview
- 💳 Multiple metode pembayaran (Tunai, Kartu, Transfer)
- 🧾 Sistem diskon per item
- 🧮 Perhitungan kembalian otomatis

### 3. Manajemen Inventori
- ➕ Tambah produk dengan informasi lengkap
- ✏️ Edit/update harga dan stok
- 🗑️ Hapus produk yang tidak digunakan
- 🔎 Search dan filter produk
- 📈 Tracking stok dan profit margin

### 4. Laporan & Analytics
- 📊 Ringkasan penjualan harian
- 💰 Total pendapatan dan nilai inventori
- 📉 Produk dengan stok rendah
- 📋 Riwayat penjualan lengkap
- 🎯 Metode pembayaran breakdown

## 🛠️ Tech Stack

| Kategori | Teknologi |
|----------|-----------|
| **Framework** | Flutter 3.9.2+ |
| **Language** | Dart 3.9.2+ |
| **State Management** | Provider 6.1.5+ |
| **Database** | SQLite (sqflite) |
| **UI Design** | Material Design 3 |
| **Utilities** | UUID, Intl |

## 📱 Persyaratan Sistem

### Untuk Development
- Flutter SDK v3.9.2 atau lebih baru
- Dart SDK v3.9.2 atau lebih baru
- Android SDK atau Xcode (untuk iOS)
- IDE: Android Studio, VS Code, atau IntelliJ

### Untuk Production
- Android 8.0 (API 26) atau lebih baru
- iOS 11.0 atau lebih baru
- RAM minimal: 2GB
- Storage minimal: 50MB

## 🚀 Quick Start

### 1. Installation

```bash
# Clone repository
git clone <repository-url>
cd apotek

# Install dependencies
flutter pub get

# Run aplikasi
flutter run
```

### 2. Build APK

```bash
# Build release APK
flutter build apk --release

# File akan tersimpan di: build/app/outputs/flutter-apk/app-release.apk
```

### 3. Build App Bundle (untuk Play Store)

```bash
# Build App Bundle
flutter build appbundle --release

# File akan tersimpan di: build/app/outputs/bundle/release/app-release.aab
```

## 📚 Dokumentasi

Untuk dokumentasi lengkap, lihat:
- [DOKUMENTASI.md](./DOKUMENTASI.md) - Dokumentasi lengkap aplikasi
- [DEVELOPMENT_GUIDE.md](./DEVELOPMENT_GUIDE.md) - Panduan untuk developer
- [MAINTENANCE_CHECKLIST.md](./MAINTENANCE_CHECKLIST.md) - Checklist pemeliharaan

## 📂 Struktur Proyek

```
apotek/
├── lib/
│   ├── main.dart                 # Entry point
│   ├── config/                   # Konfigurasi
│   │   ├── theme.dart            # Tema aplikasi
│   │   └── constants.dart        # Konstanta global
│   ├── models/                   # Data models
│   │   ├── product.dart
│   │   ├── cart_item.dart
│   │   └── sale.dart
│   ├── services/                 # Business logic
│   │   └── database_service.dart
│   ├── providers/                # State management
│   │   ├── product_provider.dart
│   │   ├── cart_provider.dart
│   │   └── sales_provider.dart
│   ├── screens/                  # UI Screens
│   │   ├── home_screen.dart
│   │   ├── pos_screen.dart
│   │   ├── inventory_screen.dart
│   │   └── reports_screen.dart
│   ├── widgets/                  # Reusable UI components
│   │   ├── buttons.dart
│   │   ├── cards.dart
│   │   └── common_widgets.dart
│   └── utils/                    # Utility functions
│       └── formatters.dart
├── android/                      # Android native
├── ios/                          # iOS native
├── pubspec.yaml                  # Dependencies
├── DOKUMENTASI.md               # Dokumentasi lengkap
├── DEVELOPMENT_GUIDE.md         # Panduan development
└── MAINTENANCE_CHECKLIST.md    # Checklist maintenance
```

## 🎨 UI/UX Preview

### Dashboard
Halaman pertama menampilkan statistik penjualan dan monitoring stok

### POS Screen
Interface penjualan dengan:
- Grid produk di sebelah kiri
- Cart summary di sebelah kanan
- Quick add ke cart
- Checkout dengan metode pembayaran

### Inventory
Manajemen produk dengan CRUD lengkap

### Reports
Analitik penjualan dan monitoring stok

## 🔐 Security Features

✅ Input validation di semua form
✅ Prevent SQL injection dengan parameterized queries
✅ No hardcoded secrets
✅ Database encryption ready
✅ Secure error messages

## 🚀 Performance

- ⚡ Startup time: < 2 detik
- 🎯 List scroll: 60 FPS
- 💾 Memory usage: < 100MB
- 🔋 Battery efficient

## 📝 Panduan Penggunaan

### Menambah Produk

1. Buka menu **Inventori**
2. Tap tombol **+** di pojok kanan atas
3. Isi semua field:
   - Nama produk (contoh: Paracetamol 500mg)
   - Kode produk (contoh: PAR-500)
   - Kategori (pilih dari dropdown)
   - Unit (pilih dari dropdown)
   - Stok awal
   - Harga beli
   - Harga jual
4. Tap **Tambah**

### Melakukan Penjualan

1. Buka menu **Penjualan**
2. Cari produk menggunakan search bar atau filter kategori
3. Tap produk untuk menambahkannya
4. Tentukan jumlah pembelian
5. Produk akan muncul di keranjang (sebelah kanan)
6. Lakukan repeat untuk produk lainnya
7. Tap **Checkout** di bawah
8. Pilih metode pembayaran
9. Masukkan jumlah uang yang diterima
10. Sistem akan otomatis menghitung kembalian
11. Tap **Selesaikan** untuk menutup transaksi

### Melihat Laporan

1. Buka menu **Laporan**
2. Scroll untuk melihat:
   - Statistik penjualan
   - Riwayat transaksi
   - Produk stok rendah

## 🛠️ Troubleshooting

### Q: Aplikasi crash saat dibuka
**A**: Coba:
1. Hapus aplikasi
2. Jalankan `flutter clean`
3. Install ulang dengan `flutter run`

### Q: Produk tidak muncul di POS
**A**: Pastikan:
1. Produk sudah ditambahkan di Inventori
2. Stok produk > 0
3. Pull refresh halaman (tarik ke bawah)

### Q: Error "Database already exists"
**A**: Jalankan perintah berikut:
```bash
flutter clean
flutter pub get
flutter run
```

### Q: State management tidak bekerja
**A**: Pastikan:
1. Provider sudah didaftarkan di `main.dart`
2. Import yang benar dari provider
3. Menggunakan `context.read()` atau `Consumer`

## 🤝 Contributing

Untuk berkontribusi:
1. Fork repository
2. Buat branch baru: `git checkout -b feature/nama-fitur`
3. Commit changes: `git commit -m 'Add feature'`
4. Push ke branch: `git push origin feature/nama-fitur`
5. Buat Pull Request

## 📋 Roadmap

### Version 1.0.0 (Current)
- ✅ Dashboard
- ✅ POS System
- ✅ Inventory Management
- ✅ Reports

### Version 1.1.0 (Planned)
- [ ] Export laporan ke PDF
- [ ] Notifikasi stok rendah
- [ ] Backup otomatis

### Version 2.0.0 (Planned)
- [ ] Cloud sync
- [ ] Multi-user support
- [ ] Advanced reporting
- [ ] Integration dengan accounting

## 📞 Support

Jika ada pertanyaan atau issue:
1. Buka GitHub Issues
2. Hubungi tim support
3. Lihat dokumentasi di repository

## 📄 Lisensi

Proyek ini bebas untuk digunakan untuk keperluan komersial maupun non-komersial.

## 🙏 Acknowledgments

Dibuat dengan ❤️ untuk memudahkan pengelolaan apotek di Indonesia.

---

**Last Updated**: December 2024
**Version**: 1.0.0
**Maintainer**: Development Team
