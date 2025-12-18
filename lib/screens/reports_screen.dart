import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/services.dart';
import '../widgets/widgets.dart';
import '../utils/formatters.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadData();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    try {
      if (mounted) context.read<SalesProvider>().loadSales();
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Laporan',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ringkasan Penjualan',
              style: TextStyles.headingSmall,
            ),
            const SizedBox(height: 16),
            Consumer2<SalesProvider, ProductProvider>(
              builder: (context, salesProvider, productProvider, _) {
                final totalRevenue = salesProvider.totalSales;
                final transactionCount = salesProvider.transactionCount;
                final totalProducts = productProvider.products.length;
                final totalInventoryValue = productProvider.products.fold(
                  0.0,
                  (sum, product) =>
                      sum + (product.quantity * product.sellPrice),
                );

                return GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    StatCard(
                      label: 'Total Pendapatan',
                      value: CurrencyFormatter.format(totalRevenue),
                      icon: Icons.attach_money,
                      backgroundColor: Colors.green,
                      iconColor: Colors.green,
                    ),
                    StatCard(
                      label: 'Total Transaksi',
                      value: transactionCount.toString(),
                      icon: Icons.receipt,
                      backgroundColor: Colors.blue,
                      iconColor: Colors.blue,
                    ),
                    StatCard(
                      label: 'Total Produk',
                      value: totalProducts.toString(),
                      icon: Icons.inventory_2,
                      backgroundColor: Colors.purple,
                      iconColor: Colors.purple,
                    ),
                    StatCard(
                      label: 'Nilai Inventori',
                      value: CurrencyFormatter.format(totalInventoryValue),
                      icon: Icons.warehouse,
                      backgroundColor: Colors.orange,
                      iconColor: Colors.orange,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text(
              'Penjualan Terbaru',
              style: TextStyles.titleMedium,
            ),
            const SizedBox(height: 12),
            Consumer<SalesProvider>(
              builder: (context, salesProvider, _) {
                if (salesProvider.isLoading) {
                  return const LoadingWidget();
                }

                if (salesProvider.sales.isEmpty) {
                  return EmptyState(
                    icon: Icons.receipt_long,
                    title: 'Tidak Ada Data Penjualan',
                    message: 'Mulai dengan melakukan transaksi',
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: salesProvider.sales.take(10).length,
                  itemBuilder: (context, index) {
                    final sale = salesProvider.sales[index];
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
                            Icons.receipt,
                            color: Colors.blue.shade400,
                          ),
                        ),
                        title: Text(
                          'Transaksi ${DateFormatter.formatDateTime(sale.createdAt)}',
                          style: TextStyles.labelLarge,
                        ),
                        subtitle: Text(
                          'Item: ${sale.itemCount} | ${sale.paymentMethod.name.toUpperCase()}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        trailing: Text(
                          CurrencyFormatter.format(sale.totalAmount),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 24),
            Text(
              'Produk Dengan Stok Rendah',
              style: TextStyles.titleMedium,
            ),
            const SizedBox(height: 12),
            Consumer<ProductProvider>(
              builder: (context, productProvider, _) {
                final lowStockProducts =
                    productProvider.products
                        .where((p) => p.quantity < 10)
                        .toList();

                if (lowStockProducts.isEmpty) {
                  return EmptyState(
                    icon: Icons.check_circle,
                    title: 'Semua Stok Terpenuhi',
                    message: 'Tidak ada produk dengan stok rendah',
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: lowStockProducts.length,
                  itemBuilder: (context, index) {
                    final product = lowStockProducts[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      color: Colors.orange.shade50,
                      child: ListTile(
                        leading: Icon(
                          Icons.warning,
                          color: Colors.orange,
                        ),
                        title: Text(product.name),
                        subtitle: Text(
                          'Stok: ${product.quantity} ${product.unit}',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        trailing: Text(
                          '${product.quantity}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange.shade700,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
