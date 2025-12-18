import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/services.dart';
import '../widgets/widgets.dart';
import '../utils/formatters.dart';

/// Enhanced and structured POS screen
class EnhancedPOSScreen extends StatefulWidget {
  const EnhancedPOSScreen({super.key});

  @override
  State<EnhancedPOSScreen> createState() => _EnhancedPOSScreenState();
}

class _EnhancedPOSScreenState extends State<EnhancedPOSScreen> {
  final searchController = TextEditingController();
  String selectedCategory = 'Semua';
  String selectedPaymentMethod = 'Tunai';
  double discountPercentage = 0;
  bool isProcessing = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadData();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    try {
      context.read<ProductProvider>().loadProducts();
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

  void _showCheckoutDialog() {
    showDialog(
      context: context,
      builder: (context) => CheckoutDialog(
        onConfirm: _processCheckout,
        discountPercentage: discountPercentage,
        paymentMethod: selectedPaymentMethod,
      ),
    );
  }

  Future<void> _processCheckout() async {
    if (!mounted) return;
    setState(() => isProcessing = true);

    try {
      final cart = context.read<CartProvider>();
      if (cart.items.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Keranjang kosong')),
        );
        return;
      }

      // map selectedPaymentMethod to internal enum
      final PaymentMethod paymentMethodEnum = _mapPaymentStringToEnum(selectedPaymentMethod);

      final total = cart.total;
      final discount = total * (discountPercentage / 100);
      final finalAmount = total - discount;

      // Use finalAmount as paid amount for now
      await cart.checkout(paymentMethodEnum, finalAmount, notes: 'Diskon $discountPercentage%');

      if (mounted) {
        Navigator.pop(context);
        _showSuccessDialog(finalAmount);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => isProcessing = false);
    }
  }

  PaymentMethod _mapPaymentStringToEnum(String s) {
    switch (s) {
      case 'Tunai':
        return PaymentMethod.cash;
      case 'Kartu Kredit':
        return PaymentMethod.card;
      case 'Transfer Bank':
        return PaymentMethod.transfer;
      default:
        return PaymentMethod.cash;
    }
  }

  void _showSuccessDialog(double finalAmount) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('✅ Transaksi Berhasil'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Pembayaran'),
                Text(CurrencyFormatter.format(finalAmount), style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Text('Metode: $selectedPaymentMethod'),
            const SizedBox(height: 8),
            Text('Waktu: ${DateFormatter.formatDateTime(DateTime.now())}', style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Sistem Penjualan', showBackButton: true),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 700;

            // Products panel
            final Widget productsWidget = Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                          ),
                          child: TextField(
                            controller: searchController,
                            decoration: InputDecoration(
                              hintText: 'Cari produk atau scan barcode...',
                              prefixIcon: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Icon(Icons.search, color: Colors.grey),
                              ),
                              border: InputBorder.none,
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: () => Navigator.pushNamed(context, '/inventory'),
                        icon: const Icon(Icons.add_box_outlined, size: 18),
                        label: const Text('Tambah Produk'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00796B),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(
                  height: 48,
                  child: Consumer<ProductProvider>(
                    builder: (context, provider, _) {
                      final cats = ['Semua', ...provider.categories];
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemBuilder: (context, i) {
                          final c = cats[i];
                          final sel = selectedCategory == c;
                          return ChoiceChip(
                            label: Text(c),
                            selected: sel,
                            onSelected: (_) => setState(() => selectedCategory = c),
                          );
                        },
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemCount: cats.length,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),

                // Product grid
                Expanded(
                  child: Consumer<ProductProvider>(
                    builder: (context, provider, _) {
                      try {
                        if (provider.isLoading) return const LoadingWidget();
                        var products = provider.products;
                        if (selectedCategory != 'Semua') products = products.where((p) => p.category == selectedCategory).toList();
                        if (searchController.text.isNotEmpty) products = products.where((p) => p.name.toLowerCase().contains(searchController.text.toLowerCase()) || p.code.toLowerCase().contains(searchController.text.toLowerCase())).toList();
                        if (products.isEmpty) return const Center(child: Text('Tidak ada produk'));

                        final crossCount = (constraints.maxWidth / 200).floor().clamp(1, 3);
                        return GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: crossCount, childAspectRatio: 0.9, crossAxisSpacing: 12, mainAxisSpacing: 12),
                          itemCount: products.length,
                          itemBuilder: (context, i) => _productCard(products[i]),
                        );
                      } catch (e) {
                        return Center(child: Text('Error loading products: $e'));
                      }
                    },
                  ),
                ),
              ],
            );

            // Cart panel
            final Widget cartWidget = Container(
              color: Colors.grey.shade50,
              width: isNarrow ? double.infinity : null,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    color: Colors.blue.shade700,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Keranjang', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Consumer<CartProvider>(builder: (context, cart, _) => Text('${cart.items.length} item', style: TextStyle(color: Colors.white.withValues(alpha: 0.95)))),
                      ],
                    ),
                  ),

                  // Items
                  Expanded(
                    child: Consumer<CartProvider>(
                      builder: (context, cart, _) {
                        try {
                          if (cart.items.isEmpty) return const Center(child: EmptyState(icon: Icons.shopping_cart_outlined, title: 'Keranjang Kosong', message: 'Tambahkan produk dari panel kiri'));
                          return ListView.separated(
                            padding: const EdgeInsets.all(12),
                            itemCount: cart.items.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 8),
                            itemBuilder: (context, i) {
                              final it = cart.items[i];
                              return _cartTile(it, cart);
                            },
                          );
                        } catch (e) {
                          return Center(child: Text('Error loading cart: $e'));
                        }
                      },
                    ),
                  ),

                  // Order detail card
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2))],
                    ),
                    child: Consumer<CartProvider>(builder: (context, cart, _) {
                      final total = cart.total;
                      final discount = total * (discountPercentage / 100);
                      final finalAmount = total - discount;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text('Detail Pesanan', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),

                          // items (compact)
                          if (cart.items.isNotEmpty)
                            ...cart.items.map((it) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(child: Text(it.product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11))),
                                      const SizedBox(width: 6),
                                      Text('${it.quantity}x ${CurrencyFormatter.format(it.product.sellPrice)}', style: const TextStyle(color: Colors.grey, fontSize: 10)),
                                    ],
                                  ),
                                ))
                          else
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Center(child: Text('Keranjang kosong', style: TextStyle(color: Colors.grey.shade600, fontSize: 11))),
                            ),

                          const SizedBox(height: 4),
                          const Divider(height: 4),

                          const Text('Total', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text(CurrencyFormatter.format(finalAmount), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF00796B))),

                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: cart.items.isEmpty || isProcessing ? null : _showCheckoutDialog,
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00796B), padding: const EdgeInsets.symmetric(vertical: 9), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                            child: const Text('BAYAR SEKARANG', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 0.4)),
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            );

            if (isNarrow) {
              final cartHeight = (constraints.maxHeight * 0.38).clamp(250.0, 420.0);
              return Column(
                children: [
                  Expanded(flex: 3, child: productsWidget),
                  const SizedBox(height: 2),
                  SizedBox(height: cartHeight, child: cartWidget),
                ],
              );
            }

            return Row(
              children: [
                Expanded(flex: 2, child: productsWidget),
                Expanded(flex: 1, child: cartWidget),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _productCard(Product product) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1.5,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: product.quantity > 0
              ? () {
                  context.read<CartProvider>().addItem(product, 1);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${product.name} ditambahkan')));
                }
              : null,
          child: Container(
            constraints: const BoxConstraints(minHeight: 140),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
                      child: const Icon(Icons.local_pharmacy_rounded, color: Color(0xFF00796B)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Stok: ${product.quantity}', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                const Spacer(),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(CurrencyFormatter.format(product.sellPrice), style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00796B), fontSize: 14)),
                  ElevatedButton(
                    onPressed: product.quantity > 0 ? () => context.read<CartProvider>().addItem(product, 1) : null,
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00796B), shape: const CircleBorder(), padding: const EdgeInsets.all(10), minimumSize: const Size(38, 38)),
                    child: const Icon(Icons.add, size: 18),
                  ),
                ])
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cartTile(CartItem item, CartProvider cart) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(child: Text(item.product.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 8),
            Text(CurrencyFormatter.format(item.product.sellPrice)),
            const SizedBox(width: 8),
            Row(children: [
              IconButton(icon: const Icon(Icons.remove, size: 18), onPressed: () => cart.updateQuantity(item.id, item.quantity - 1)),
              Text('${item.quantity}'),
              IconButton(icon: const Icon(Icons.add, size: 18), onPressed: () => cart.updateQuantity(item.id, item.quantity + 1)),
            ]),
            IconButton(icon: Icon(Icons.delete, color: Colors.red.shade600), onPressed: () => cart.removeItem(item.id)),
          ],
        ),
      ),
    );
  }
}

/// Simple checkout confirmation dialog used by the POS screen.
class CheckoutDialog extends StatefulWidget {
  final VoidCallback onConfirm;
  final double discountPercentage;
  final String paymentMethod;

  const CheckoutDialog({
    required this.onConfirm,
    required this.discountPercentage,
    required this.paymentMethod,
    super.key,
  });

  @override
  State<CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<CheckoutDialog> {
  final TextEditingController paidController = TextEditingController();

  @override
  void dispose() {
    paidController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Konfirmasi Pembayaran'),
      content: Consumer<CartProvider>(builder: (context, cart, _) {
        final total = cart.total;
        final discount = total * (widget.discountPercentage / 100);
        final finalAmount = total - discount;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Subtotal'), Text(CurrencyFormatter.format(total))]),
            if (widget.discountPercentage > 0) ...[
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Diskon'), Text('-${CurrencyFormatter.format(discount)}')]),
            ],
            const Divider(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)), Text(CurrencyFormatter.format(finalAmount), style: const TextStyle(fontWeight: FontWeight.bold))]),
            const SizedBox(height: 12),
            Text('Metode: ${widget.paymentMethod}'),
            if (widget.paymentMethod == 'Tunai') ...[
              const SizedBox(height: 8),
              TextField(controller: paidController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Dibayar')),
            ],
          ],
        );
      }),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
        ElevatedButton(
          onPressed: () {
            widget.onConfirm();
            Navigator.pop(context);
          },
          child: const Text('Konfirmasi'),
        ),
      ],
    );
  }
}
