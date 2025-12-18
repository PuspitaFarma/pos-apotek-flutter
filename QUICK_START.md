# 🚀 QUICK START GUIDE - Panduan Cepat Mulai

## 5 Menit Setup

### 1. Prepare Environment
```bash
# Pastikan Flutter & Dart installed
flutter --version
dart --version

# Navigate ke project
cd c:\Users\ikhsa\OneDrive\Desktop\flutter\apotek
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run Application
```bash
flutter run
```

### 4. Test on Device
```bash
# List devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

### 5. Build APK (Optional)
```bash
flutter build apk --release
```

---

## 📱 First Time Usage

### Opening the App
1. App launches → **Home Screen** (Dashboard)
2. See stats for today's sales
3. Choose action: **Penjualan**, **Inventori**, **Laporan**

### Adding First Product
1. Tap **Inventori**
2. Tap **+** button
3. Fill form:
   - Nama: Aspirin 500mg
   - Kode: ASP-500
   - Kategori: Obat Umum
   - Unit: Tablet
   - Stok: 100
   - Harga Beli: 3000
   - Harga Jual: 5000
4. Tap **Tambah** → Done!

### Making First Sale
1. Tap **Penjualan**
2. Find your product (Aspirin 500mg)
3. Tap to add to cart
4. Set quantity: 2
5. Tap **Tambah ke Keranjang**
6. Tap **Checkout**
7. Enter payment amount: 10000
8. Tap **Selesaikan** → Done!

### Checking Reports
1. Tap **Laporan**
2. See today's sales stats
3. Scroll to view transaction history

---

## 🔧 Common Commands

### Development
```bash
# Run with hot reload
flutter run

# Run with profiler
flutter run --profile

# Run in release mode
flutter run --release

# Clean build
flutter clean

# Get dependencies
flutter pub get

# Format code
flutter format lib/

# Analyze code
flutter analyze
```

### Testing
```bash
# Run tests
flutter test

# Run app in debug
flutter run --debug

# View logs
flutter logs
```

### Building
```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release

# Build debug APK
flutter build apk --debug
```

---

## 📂 File Navigation

**Current Structure**:
```
apotek/
├── lib/              # Source code
├── android/          # Android native
├── ios/              # iOS native
├── pubspec.yaml      # Dependencies
├── README.md         # Overview
├── DOKUMENTASI.md    # Full docs
└── [other docs]
```

**Key Files**:
- `lib/main.dart` - App entry point
- `lib/screens/` - All UI screens
- `lib/models/` - Data models
- `lib/providers/` - State management
- `lib/services/` - Database & backend

---

## 🎯 Features Summary

| Feature | Location | Hotkey |
|---------|----------|--------|
| **Dashboard** | Home | Auto on launch |
| **Penjualan** | POS Screen | Tap "Penjualan" |
| **Inventori** | Inventory | Tap "Inventori" |
| **Laporan** | Reports | Tap "Laporan" |
| **Add Product** | Inventori | Tap "+" button |
| **Search** | Any list | Type in search |
| **Checkout** | POS | Tap "Checkout" |

---

## 💡 Pro Tips

### Faster Development
```bash
# Use -v for hot reload
flutter run -v

# Connect multiple devices
flutter run -d all

# Use Ctrl+C to stop
# Use 'r' for hot reload
# Use 'R' for full restart
```

### Better Debugging
```bash
# View all logs
flutter logs

# Save logs to file
flutter logs > app.log

# Monitor performance
flutter run --profile
```

### Building Faster
```bash
# Build with split APKs
flutter build apk --split-per-abi

# Use release mode
flutter run --release
```

---

## 🐛 Troubleshooting Quick Fixes

| Problem | Solution |
|---------|----------|
| App won't run | `flutter clean && flutter pub get` |
| Port already in use | `flutter run --verbose` |
| Dependencies issue | `flutter pub get --force` |
| Build fails | `flutter clean` then `flutter build apk` |
| Emulator slow | Use real device or increase RAM |
| Database error | Delete app & reinstall |

---

## 📚 Documentation Index

| Doc | Purpose | Read Time |
|-----|---------|-----------|
| **README.md** | Overview & features | 5 min |
| **DOKUMENTASI.md** | Complete documentation | 20 min |
| **DEVELOPMENT_GUIDE.md** | Dev workflow & patterns | 15 min |
| **MAINTENANCE_CHECKLIST.md** | Maintenance procedures | 10 min |
| **TESTING_GUIDE.md** | Testing procedures | 15 min |
| **PROJECT_SUMMARY.md** | Project status & stats | 5 min |

---

## ✅ Quick Checklist

### Before First Run
- [ ] Flutter installed
- [ ] Device/emulator ready
- [ ] Project path correct
- [ ] No existing build errors

### After Installation
- [ ] App launches
- [ ] Dashboard visible
- [ ] Can navigate between screens
- [ ] No crashes

### Ready to Use
- [ ] Can add product
- [ ] Can perform sale
- [ ] Can view reports
- [ ] No errors

---

## 🎓 Learning Path

### Day 1 - Understanding
1. Read README.md
2. Launch app & explore
3. Add few products
4. Make test sale

### Day 2 - Operations
1. Read DOKUMENTASI.md
2. Practice inventory management
3. Practice POS operations
4. View reports

### Day 3 - Maintenance
1. Read DEVELOPMENT_GUIDE.md
2. Understand code structure
3. Plan customizations
4. Review best practices

---

## 🚀 Next Steps

### Short Term
```
1. Test all features
2. Add real products
3. Make actual sales
4. Review reports
```

### Medium Term
```
1. Backup data regularly
2. Monitor performance
3. Gather user feedback
4. Plan v1.1.0 features
```

### Long Term
```
1. Custom theming
2. Feature additions
3. Performance optimization
4. Scaling preparation
```

---

## 📞 Quick Help

### Common Questions

**Q: How to add product?**
→ Inventori → + → Fill form → Tambah

**Q: How to make sale?**
→ Penjualan → Select product → Checkout → Done

**Q: How to see reports?**
→ Laporan → View statistics

**Q: How to backup data?**
→ See MAINTENANCE_CHECKLIST.md

**Q: How to customize app?**
→ See DEVELOPMENT_GUIDE.md

---

## 🎯 Success Metrics

### Performance Goals
- ✅ App opens in < 2 seconds
- ✅ Lists scroll at 60 FPS
- ✅ Search responds instantly
- ✅ No memory leaks

### Quality Goals
- ✅ Zero crashes
- ✅ All features work
- ✅ Fast performance
- ✅ Professional UI

---

## 📋 Version Info

```
App: Apotek POS v1.0.0
Status: Production Ready
Last Updated: December 2024
Tested On: Android 8.0+
```

---

## 💬 Support Resources

### In-App
- Dashboard info cards
- Navigation menu
- Help text in dialogs

### Documentation
- README.md
- DOKUMENTASI.md
- DEVELOPMENT_GUIDE.md
- TESTING_GUIDE.md

### Code
- Comments in source
- Model definitions
- Example usage

---

## 🎉 You're Ready!

Everything is set up and ready to use. 

**Next**: `flutter run`

Happy selling! 🚀

---

**Need Help?** Check the documentation files or review code comments.

**Want to Extend?** Follow DEVELOPMENT_GUIDE.md for best practices.

**Performance Issues?** See MAINTENANCE_CHECKLIST.md for optimization tips.
