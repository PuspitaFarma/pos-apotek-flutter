import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue.shade700,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade700,
                  Colors.blue.shade500,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_pharmacy,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Apotek Puspita Farma',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sistem Manajemen Apotek',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          
          // Menu Items - Accessible to both roles
          _buildMenuItem(
            context: context,
            icon: Icons.dashboard,
            title: 'Dashboard',
            onTap: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, '/');
            },
          ),
          
          _buildMenuItem(
            context: context,
            icon: Icons.shopping_cart,
            title: 'Penjualan (POS)',
            onTap: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, '/pos');
            },
          ),

          // Kasir & Admin Menu
          Consumer<AuthProvider>(
            builder: (context, auth, _) {
              // Both Kasir and Admin can access these
              return Column(
                children: [
                  _buildMenuItem(
                    context: context,
                    icon: Icons.inventory_2,
                    title: 'Manajemen Inventori',
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.pushNamed(context, '/inventory');
                    },
                  ),
                  
                  _buildMenuItem(
                    context: context,
                    icon: Icons.assessment,
                    title: 'Laporan & Analitik',
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.pushNamed(context, '/reports');
                    },
                  ),
                ],
              );
            },
          ),
          
          // Admin-only section
          Consumer<AuthProvider>(
            builder: (context, auth, _) {
              if (!auth.isAdmin) return const SizedBox.shrink();
              
              return Column(
                children: [
                  const Divider(height: 24, indent: 16, endIndent: 16),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: Text(
                      'ADMIN TOOLS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.people,
                    title: 'Kelola Pengguna',
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.pushNamed(context, '/users');
                    },
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.tune,
                    title: 'Konfigurasi Sistem',
                    onTap: () {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Konfigurasi - Segera hadir')),
                      );
                    },
                  ),
                ],
              );
            },
          ),

          const Divider(height: 24, indent: 16, endIndent: 16),
          
          // Settings Section
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'PENGATURAN',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade600,
                letterSpacing: 0.5,
              ),
            ),
          ),
          
          _buildMenuItem(
            context: context,
            icon: Icons.settings,
            title: 'Pengaturan Aplikasi',
            onTap: () {
              Navigator.of(context).pop();
              // TODO: Navigate to settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pengaturan - Segera hadir')),
              );
            },
          ),
          
          _buildMenuItem(
            context: context,
            icon: Icons.backup,
            title: 'Backup Data',
            onTap: () {
              Navigator.of(context).pop();
              // TODO: Implement backup
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Backup - Segera hadir')),
              );
            },
          ),
          
          _buildMenuItem(
            context: context,
            icon: Icons.help_outline,
            title: 'Bantuan & Panduan',
            onTap: () {
              Navigator.of(context).pop();
              _showHelpDialog(context);
            },
          ),
          
          _buildMenuItem(
            context: context,
            icon: Icons.logout,
            title: 'Logout',
            onTap: () {
              Navigator.of(context).pop();
              _showLogoutDialog(context);
            },
          ),
          
          const Divider(height: 24, indent: 16, endIndent: 16),
          
          // Footer Info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Versi Aplikasi',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'v1.0.0',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Last Updated: 17 Des 2025',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthProvider>().logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: Text(
              'Logout',
              style: TextStyle(color: Colors.red.shade600),
            ),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bantuan & Panduan'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fitur Utama:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('📊 Dashboard - Melihat statistik penjualan'),
              const Text('🛒 POS - Proses penjualan produk'),
              const Text('📦 Inventori - Kelola stok produk'),
              const Text('📈 Laporan - Analisis penjualan'),
              const SizedBox(height: 16),
              const Text(
                'Bantuan Kontak:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Email: support@apotek-pos.com'),
              const Text('WhatsApp: +62 812-3456-7890'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue.shade700),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade800,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, 
          size: 14, 
          color: Colors.grey.shade400
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        hoverColor: Colors.blue.shade50,
      ),
    );
  }
}

