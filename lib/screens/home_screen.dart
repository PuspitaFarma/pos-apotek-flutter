import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/services.dart';
import '../widgets/widgets.dart';
import '../utils/formatters.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadData();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    try {
      if (mounted) context.read<ProductProvider>().loadProducts();
      if (mounted) context.read<SalesProvider>().loadSales();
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
        title: 'Dashboard Apotek',
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pengaturan akan dibuka')),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<SalesProvider>().loadSales();
          await context.read<ProductProvider>().loadProducts();
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Card
              Card(
                elevation: 0,
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selamat Datang Kembali!',
                        style: TextStyles.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Kelola inventori dan penjualan dengan mudah',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Statistics Section
              Text(
                'Statistik Hari Ini',
                style: TextStyles.titleMedium,
              ),
              const SizedBox(height: 12),
              Consumer<SalesProvider>(
                builder: (context, salesProvider, _) {
                  final today = DateTime.now();
                  final dailySales = salesProvider.getDailySales(today);
                  final totalSales = salesProvider.totalSales;
                  final transactionCount = salesProvider.transactionCount;

                  return GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      StatCard(
                        label: 'Penjualan Hari Ini',
                        value: CurrencyFormatter.format(dailySales),
                        icon: Icons.trending_up,
                        backgroundColor: Colors.green,
                      ),
                      StatCard(
                        label: 'Total Penjualan',
                        value: CurrencyFormatter.format(totalSales),
                        icon: Icons.attach_money,
                        backgroundColor: Colors.blue,
                      ),
                      StatCard(
                        label: 'Transaksi',
                        value: transactionCount.toString(),
                        icon: Icons.receipt,
                        backgroundColor: Colors.orange,
                        iconColor: Colors.orange,
                      ),
                      Consumer<ProductProvider>(
                        builder: (context, productProvider, _) {
                          return StatCard(
                            label: 'Total Produk',
                            value: productProvider.products.length.toString(),
                            icon: Icons.inventory_2,
                            backgroundColor: Colors.purple,
                            iconColor: Colors.purple,
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),

              // Quick Actions
              Text(
                'Menu Cepat',
                style: TextStyles.titleMedium,
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildQuickActionCard(
                    context,
                    icon: Icons.shopping_cart,
                    title: 'Penjualan',
                    onTap: () => Navigator.pushNamed(context, '/pos'),
                  ),
                  _buildQuickActionCard(
                    context,
                    icon: Icons.inventory,
                    title: 'Inventori',
                    onTap: () => Navigator.pushNamed(context, '/inventory'),
                  ),
                  _buildQuickActionCard(
                    context,
                    icon: Icons.bar_chart,
                    title: 'Laporan',
                    onTap: () => Navigator.pushNamed(context, '/reports'),
                  ),
                  _buildQuickActionCard(
                    context,
                    icon: Icons.settings,
                    title: 'Pengaturan',
                    onTap: () => Navigator.pushNamed(context, '/settings'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Inventory Summary
              Text(
                'Status Inventori',
                style: TextStyles.titleMedium,
              ),
              const SizedBox(height: 12),
              Consumer<ProductProvider>(
                builder: (context, productProvider, _) {
                  if (productProvider.isLoading) {
                    return const LoadingWidget();
                  }

                  if (productProvider.products.isEmpty) {
                    return EmptyState(
                      icon: Icons.inventory_2,
                      title: 'Tidak Ada Produk',
                      message: 'Tambahkan produk untuk memulai',
                      action: PrimaryButton(
                        label: 'Tambah Produk',
                        onPressed: () =>
                            Navigator.pushNamed(context, '/inventory'),
                      ),
                    );
                  }

                  final lowStockProducts = productProvider.products
                      .where((p) => p.quantity < 10)
                      .toList();

                  return Column(
                    children: [
                      if (lowStockProducts.isNotEmpty)
                        Card(
                          color: Colors.orange.shade50,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.warning_rounded,
                                  color: Colors.orange,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Stok Rendah',
                                        style: TextStyles.labelLarge,
                                      ),
                                      Text(
                                        '${lowStockProducts.length} produk memiliki stok kurang dari 10 unit',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        Card(
                          color: Colors.green.shade50,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Semua Stok Terpenuhi',
                                        style: TextStyles.labelLarge,
                                      ),
                                      Text(
                                        'Inventori dalam kondisi baik',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0,
        color: Colors.blue.shade50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: Colors.blue.shade200,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyles.labelLarge.copyWith(
                color: Colors.blue.shade900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
