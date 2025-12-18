# TESTING GUIDE - Panduan Testing Aplikasi Apotek POS

## 🧪 Testing Strategy

Panduan ini menjelaskan cara melakukan testing manual untuk aplikasi Apotek POS.

---

## 📋 Pre-Testing Setup

### Prerequisites
- ✅ Flutter installed & configured
- ✅ Device/Emulator ready
- ✅ Dependencies installed (`flutter pub get`)

### Device Setup
```bash
# List available devices
flutter devices

# Run pada emulator Android
flutter run

# Run pada device fisik (jika connected)
flutter run
```

---

## ✅ Smoke Testing

### Test: App Launch
**Objective**: Verify aplikasi dapat dibuka tanpa crash

**Steps**:
1. Close aplikasi jika sudah running
2. Jalankan `flutter run`
3. Aplikasi harus terbuka di Home screen

**Expected Result**: ✅ App opens successfully, home screen displayed

---

## 🏠 Dashboard Testing

### Test 1: Dashboard Load
**Objective**: Verify dashboard menampilkan dengan benar

**Steps**:
1. App launched (Home screen)
2. Verify semua cards terlihat jelas
3. Scroll ke bawah untuk lihat semua content

**Expected Result**: ✅ Dashboard fully visible, no layout issues

### Test 2: Statistics Display
**Objective**: Verify statistik ditampilkan

**Steps**:
1. Lihat stats cards (Penjualan Hari Ini, Total Penjualan, dll)
2. Values harus bertipe number/currency

**Expected Result**: ✅ All stats visible with proper formatting

### Test 3: Quick Actions
**Objective**: Verify quick action buttons berfungsi

**Steps**:
1. Tap "Penjualan" button
2. Tap back, kemudian tap "Inventori"
3. Tap back, kemudian tap "Laporan"
4. Tap back, kemudian tap "Pengaturan"

**Expected Result**: ✅ Navigation bekerja untuk semua buttons

### Test 4: Inventory Status
**Objective**: Verify inventory status section

**Steps**:
1. Lihat inventory status section
2. Jika sudah ada produk dengan stok < 10, harus ada warning
3. Jika tidak ada, harus ada "Semua Stok Terpenuhi" message

**Expected Result**: ✅ Proper status displayed

---

## 📦 Inventory Testing

### Test 1: Add Product
**Objective**: Verify dapat menambah produk baru

**Steps**:
1. Tap "Inventori" dari dashboard
2. Tap tombol "+" di AppBar
3. Fill form:
   - Nama: "Paracetamol 500mg"
   - Kode: "PAR-500"
   - Kategori: "Obat Umum"
   - Unit: "Tablet"
   - Stok: 100
   - Harga Beli: 5000
   - Harga Jual: 8000
4. Tap "Tambah"

**Expected Result**: ✅ Product added successfully, SnackBar shown

### Test 2: View Product List
**Objective**: Verify produk muncul di list

**Steps**:
1. After adding product, refresh screen
2. Verify produk Paracetamol terlihat di list
3. Cek details: nama, kode, harga, stok

**Expected Result**: ✅ Product visible with all details correct

### Test 3: Search Product
**Objective**: Verify search functionality

**Steps**:
1. Ketik "paracetamol" di search box
2. Produk harus filter
3. Hapus search, ketik "PAR-500"
4. Harus tetap show produk

**Expected Result**: ✅ Search works by name & code

### Test 4: Edit Product
**Objective**: Verify dapat edit produk

**Steps**:
1. Tap produk dari list
2. Dialog muncul dengan form
3. Ubah stok dari 100 menjadi 150
4. Ubah harga jual dari 8000 menjadi 9000
5. Tap "Simpan"

**Expected Result**: ✅ Product updated successfully

### Test 5: Delete Product
**Objective**: Verify dapat delete produk

**Steps**:
1. Long press produk di list
2. Tap "Hapus"
3. Confirmation dialog muncul
4. Tap "Hapus" untuk confirm
5. Produk harus hilang dari list

**Expected Result**: ✅ Product deleted successfully

### Test 6: Low Stock Indication
**Objective**: Verify stok rendah ditampilkan dengan warna berbeda

**Steps**:
1. Add product dengan stok 5 (di bawah threshold 10)
2. Stok harus ditampilkan dengan warna merah
3. Add product dengan stok 20
4. Stok harus ditampilkan dengan warna normal/hijau

**Expected Result**: ✅ Low stock shown in different color

---

## 🛒 POS Testing

### Test 1: Browse Products
**Objective**: Verify dapat melihat produk di POS

**Steps**:
1. Tap "Penjualan" dari dashboard
2. Grid produk harus visible
3. Scroll untuk lihat lebih banyak produk

**Expected Result**: ✅ Products displayed in grid format

### Test 2: Search in POS
**Objective**: Verify search bekerja di POS

**Steps**:
1. Ketik "paracetamol" di search box
2. Grid harus filter ke produk yang match
3. Clear search
4. All products kembali

**Expected Result**: ✅ Search filters products correctly

### Test 3: Filter by Category
**Objective**: Verify category filter

**Steps**:
1. Tap "Obat Umum" chip
2. Hanya produk dengan category tersebut yang show
3. Tap "Semua" 
4. Semua produk kembali

**Expected Result**: ✅ Category filter works

### Test 4: Add to Cart
**Objective**: Verify dapat add produk ke cart

**Steps**:
1. Tap product di grid
2. Dialog muncul dengan quantity selector
3. Atur quantity jadi 2
4. Tap "Tambah ke Keranjang"
5. Success SnackBar muncul

**Expected Result**: ✅ Product added to cart

### Test 5: Cart Display
**Objective**: Verify cart ditampilkan dengan benar

**Steps**:
1. Lihat cart section (sebelah kanan)
2. Item Paracetamol harus visible dengan quantity 2
3. Harga per item harus terlihat
4. Total harus calculated dengan benar

**Expected Result**: ✅ Cart displays correctly with totals

### Test 6: Update Cart Quantity
**Objective**: Verify dapat ubah quantity di cart

**Steps**:
1. Lihat cart item
2. Tap tombol "+" untuk increase quantity
3. Quantity harus update ke 3
4. Tap tombol "-" untuk decrease
5. Quantity kembali jadi 2

**Expected Result**: ✅ Quantity updates correctly

### Test 7: Remove from Cart
**Objective**: Verify dapat hapus dari cart

**Steps**:
1. Lihat cart item
2. Tap tombol "X" (close/remove)
3. Item harus hilang dari cart
4. Total harus update

**Expected Result**: ✅ Item removed & total updated

### Test 8: Add Multiple Products
**Objective**: Verify dapat add produk berbeda

**Steps**:
1. Clear cart atau start fresh
2. Add 2x Paracetamol
3. Add 3x Vitamin C (tambah produk baru jika belum ada)
4. Cart harus show 2 items dengan total quantity 5

**Expected Result**: ✅ Multiple items in cart work correctly

### Test 9: Discount Calculation
**Objective**: Verify discount berfungsi

**Steps**:
1. Ada item di cart
2. Lihat total (misal: 16000)
3. Tap item, ubah discount ke 10%
4. Total harus berkurang (16000 - 1600 = 14400)

**Expected Result**: ✅ Discount calculated correctly

### Test 10: Checkout Process
**Objective**: Verify checkout flow

**Steps**:
1. Ada items di cart
2. Tap "Checkout"
3. Dialog muncul dengan summary
4. Lihat total amount
5. Select payment method (Cash)
6. Input paid amount (lebih besar dari total)
7. Verify kembalian calculated
8. Tap "Selesaikan"

**Expected Result**: ✅ Checkout completes successfully

### Test 11: Clear Cart
**Objective**: Verify clear cart

**Steps**:
1. Ada items di cart
2. Tap "Bersihkan"
3. Confirmation dialog
4. Tap "Hapus"
5. Cart harus kosong

**Expected Result**: ✅ Cart cleared

---

## 📊 Reports Testing

### Test 1: Reports Load
**Objective**: Verify reports page load

**Steps**:
1. Tap "Laporan" dari dashboard
2. Page harus load tanpa error
3. Statistics cards visible

**Expected Result**: ✅ Reports page loads correctly

### Test 2: Statistics Display
**Objective**: Verify statistik ditampilkan

**Steps**:
1. Lihat 4 stat cards
2. Verify values ada (bisa 0 jika belum transaksi)
3. Verify formatting (mata uang, angka)

**Expected Result**: ✅ All statistics displayed

### Test 3: Sales History
**Objective**: Verify riwayat penjualan

**Steps**:
1. Scroll ke bawah
2. Lihat "Penjualan Terbaru" section
3. Jika ada transaksi, harus show di list

**Expected Result**: ✅ Sales history displayed if exists

### Test 4: Low Stock Warning
**Objective**: Verify low stock alert

**Steps**:
1. Scroll ke bawah
2. Lihat "Produk Dengan Stok Rendah"
3. Hanya produk dengan stok < 10 yang show

**Expected Result**: ✅ Only low stock products shown

---

## 🔄 Integration Testing

### Test 1: Add Product to Inventory, Then Sell
**Objective**: Verify end-to-end flow

**Steps**:
1. Buka Inventori
2. Add produk baru
3. Buka POS
4. Cari produk yang baru ditambah
5. Add ke cart & checkout
6. Verify transaksi berhasil
7. Buka Inventory lagi
8. Verify stok berkurang

**Expected Result**: ✅ Stock decreases after sale

### Test 2: Multiple Transactions
**Objective**: Verify multiple transaksi terecord

**Steps**:
1. Perform 3 transaksi
2. Buka Reports
3. Verify total transaksi count = 3
4. Verify total revenue correct

**Expected Result**: ✅ All transactions recorded

---

## 🐛 Edge Case Testing

### Test 1: Empty Cart Checkout
**Objective**: Verify tidak bisa checkout dengan cart kosong

**Steps**:
1. Clear cart
2. Tap "Checkout"
3. Button harus disabled atau dialog tidak muncul

**Expected Result**: ✅ Cannot checkout with empty cart

### Test 2: Insufficient Payment
**Objective**: Verify validasi payment amount

**Steps**:
1. Item di cart dengan total 10000
2. Checkout
3. Input paid amount 5000 (kurang)
4. Try to complete
5. Error message harus muncul

**Expected Result**: ✅ Error shown for insufficient payment

### Test 3: Invalid Product Input
**Objective**: Verify form validation

**Steps**:
1. Buka Inventori
2. Tap "+"
3. Leave required fields empty
4. Tap "Tambah"
5. Error message harus muncul

**Expected Result**: ✅ Validation prevents invalid entries

### Test 4: Duplicate Product Code
**Objective**: Verify tidak bisa add produk dengan kode sama

**Steps**:
1. Already added: PAR-500
2. Try to add another dengan kode PAR-500
3. System harus prevent atau error

**Expected Result**: ✅ Duplicate prevention works

---

## ⚡ Performance Testing

### Test 1: List Performance
**Objective**: Verify smooth scrolling dengan banyak produk

**Steps**:
1. Add 20+ produk
2. Buka POS
3. Scroll list harus smooth (60 FPS)
4. Tidak ada lag/stutter

**Expected Result**: ✅ Smooth scrolling at 60 FPS

### Test 2: Search Performance
**Objective**: Verify search response time

**Steps**:
1. Type di search box
2. List harus filter instantly
3. Tidak ada delay

**Expected Result**: ✅ Instant search results

### Test 3: Checkout Performance
**Objective**: Verify checkout tidak lag

**Steps**:
1. 10 items di cart
2. Tap checkout
3. Dialog muncul instantly
4. No lag saat fill data

**Expected Result**: ✅ Instant response

---

## 📱 Device Testing

### Test on Different Screen Sizes
- [ ] Phone 5" (small screen)
- [ ] Phone 6" (medium screen)
- [ ] Phone 7" (large screen)
- [ ] Tablet 10" (if available)

**Expected**: Layout responsive & usable di semua ukuran

---

## 🔄 Regression Testing

Sebelum setiap release, check:

- [ ] Add product masih berfungsi
- [ ] POS checkout masih smooth
- [ ] Reports menampilkan data benar
- [ ] No new crashes introduced
- [ ] Performance tetap baik

---

## 📝 Test Report Template

```
TEST REPORT - [DATE]
=====================

Tester: [Name]
Device: [Device name/model]
OS Version: [Android/iOS version]
App Version: [App version]

Test Results:
=============
Dashboard:     [PASS/FAIL]
Inventory:     [PASS/FAIL]
POS:           [PASS/FAIL]
Reports:       [PASS/FAIL]
Navigation:    [PASS/FAIL]
Search:        [PASS/FAIL]
Checkout:      [PASS/FAIL]

Issues Found:
=============
1. [Description]
2. [Description]

Notes:
======
[Any additional notes]

Overall Status: [PASS/FAIL/NEED FIXES]
```

---

## 🎯 Testing Checklist

Before deployment:

- [ ] All smoke tests passed
- [ ] Dashboard loads correctly
- [ ] Can add/edit/delete products
- [ ] POS checkout works
- [ ] Reports display correctly
- [ ] No crashes found
- [ ] Performance acceptable
- [ ] UI looks good
- [ ] Responsive on different devices
- [ ] All edge cases handled

---

## 📞 Reporting Issues

Jika menemukan bug:

1. **Document** - Catat langkah reproduksi
2. **Screenshot** - Ambil screenshot error
3. **Device Info** - Catat device & OS version
4. **Impact** - Tentukan severity
5. **Report** - Create issue di issue tracker

---

**Last Updated**: December 2024
