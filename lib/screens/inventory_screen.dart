import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/services.dart';
import '../widgets/widgets.dart';
import '../utils/formatters.dart';
import '../config/constants.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final searchController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadData();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    try {
      if (mounted) context.read<ProductProvider>().loadProducts();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Manajemen Inventori',
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddProductDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Cari produk atau kode...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: Consumer<ProductProvider>(
              builder: (context, productProvider, _) {
                if (productProvider.isLoading) {
                  return const LoadingWidget();
                }

                var products = productProvider.searchProducts(
                  searchController.text,
                );

                if (products.isEmpty) {
                  return EmptyState(
                    icon: Icons.inventory_2,
                    title: 'Tidak Ada Produk',
                    message: 'Tambahkan produk pertama Anda',
                    action: PrimaryButton(
                      label: 'Tambah Produk',
                      onPressed: () => _showAddProductDialog(context),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return _buildProductListItem(context, product);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductListItem(BuildContext context, Product product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.local_pharmacy,
            color: Colors.blue.shade400,
          ),
        ),
        title: Text(
          product.name,
          style: TextStyles.titleMedium,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Kode: ${product.code}'),
            Text(
              'Kategori: ${product.category}',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Stok: ${product.quantity}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: product.quantity < 10 ? Colors.red : Colors.green,
              ),
            ),
            Text(
              CurrencyFormatter.format(product.sellPrice),
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue.shade700,
              ),
            ),
          ],
        ),
        onTap: () => _showEditProductDialog(context, product),
        onLongPress: () => _showProductOptionsMenu(context, product),
      ),
    );
  }

  void _showAddProductDialog(BuildContext context) {
    String? name, code, category, unit;
    int quantity = 0;
    double buyPrice = 0, sellPrice = 0;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Tambah Produk Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Nama Produk'),
                  onChanged: (value) => name = value,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Kode Produk'),
                  onChanged: (value) => code = value,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  decoration:
                      const InputDecoration(labelText: 'Kategori'),
                  items: AppConstants.defaultCategories
                      .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (value) => category = value,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Unit'),
                  items: AppConstants.defaultUnits
                      .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                      .toList(),
                  onChanged: (value) => unit = value,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Stok Awal'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) =>
                      quantity = int.tryParse(value) ?? 0,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Harga Beli (Rp)'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) =>
                      buyPrice = double.tryParse(value) ?? 0,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Harga Jual (Rp)'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) =>
                      sellPrice = double.tryParse(value) ?? 0,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (name == null ||
                    code == null ||
                    category == null ||
                    unit == null ||
                    name!.isEmpty ||
                    code!.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Harap isi semua field'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                final product = Product(
                  name: name!,
                  code: code!,
                  category: category!,
                  quantity: quantity,
                  buyPrice: buyPrice,
                  sellPrice: sellPrice,
                  unit: unit!,
                );

                context.read<ProductProvider>().addProduct(product).then((_) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Produk berhasil ditambahkan'),
                    ),
                  );
                });
              },
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditProductDialog(BuildContext context, Product product) {
    String name = product.name;
    String code = product.code;
    String category = product.category;
    String unit = product.unit;
    int quantity = product.quantity;
    double buyPrice = product.buyPrice;
    double sellPrice = product.sellPrice;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Edit Produk'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Nama Produk'),
                  controller: TextEditingController(text: name),
                  onChanged: (value) => name = value,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Kode Produk'),
                  controller: TextEditingController(text: code),
                  readOnly: true,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Kategori'),
                  items: AppConstants.defaultCategories
                      .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (value) => category = value ?? category,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: unit,
                  decoration: const InputDecoration(labelText: 'Unit'),
                  items: AppConstants.defaultUnits
                      .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                      .toList(),
                  onChanged: (value) => unit = value ?? unit,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Stok'),
                  controller: TextEditingController(text: quantity.toString()),
                  keyboardType: TextInputType.number,
                  onChanged: (value) =>
                      quantity = int.tryParse(value) ?? 0,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Harga Beli (Rp)'),
                  controller: TextEditingController(text: buyPrice.toString()),
                  keyboardType: TextInputType.number,
                  onChanged: (value) =>
                      buyPrice = double.tryParse(value) ?? 0,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: 'Harga Jual (Rp)'),
                  controller: TextEditingController(text: sellPrice.toString()),
                  keyboardType: TextInputType.number,
                  onChanged: (value) =>
                      sellPrice = double.tryParse(value) ?? 0,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final updatedProduct = product.copyWith(
                  name: name,
                  category: category,
                  quantity: quantity,
                  buyPrice: buyPrice,
                  sellPrice: sellPrice,
                  unit: unit,
                );

                context.read<ProductProvider>()
                    .updateProduct(updatedProduct)
                    .then((_) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Produk berhasil diperbarui'),
                    ),
                  );
                });
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showProductOptionsMenu(BuildContext context, Product product) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Edit'),
              onTap: () {
                Navigator.pop(context);
                _showEditProductDialog(context, product);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Hapus', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Konfirmasi Hapus'),
                    content: Text(
                      'Yakin ingin menghapus ${product.name}?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Batal'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context
                              .read<ProductProvider>()
                              .deleteProduct(product.id);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Produk berhasil dihapus'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text('Hapus'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
