import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/user_management_provider.dart';
import '../widgets/widgets.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  UserRole _selectedRole = UserRole.kasir;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Kelola Pengguna', showBackButton: true),
      body: Row(
        children: [
          // Sidebar
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.grey.shade100,
              child: Column(
                children: [
                  // Stats
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Consumer<UserManagementProvider>(
                      builder: (context, provider, _) {
                        final kasirCount = provider.getUserCountByRole(UserRole.kasir);
                        final adminCount = provider.getUserCountByRole(UserRole.admin);

                        return Column(
                          children: [
                            _buildStatCard(
                              title: 'Total Kasir',
                              count: kasirCount,
                              icon: Icons.person,
                              color: Colors.blue,
                            ),
                            const SizedBox(height: 12),
                            _buildStatCard(
                              title: 'Total Admin',
                              count: adminCount,
                              icon: Icons.admin_panel_settings,
                              color: Colors.orange,
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const Divider(),

                  // Filter buttons
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Filter Pengguna',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _selectedRole == UserRole.kasir
                                ? Colors.blue
                                : Colors.grey.shade300,
                            minimumSize: const Size.fromHeight(40),
                          ),
                          onPressed: () => setState(() => _selectedRole = UserRole.kasir),
                          child: Text(
                            'Kasir',
                            style: TextStyle(
                              color: _selectedRole == UserRole.kasir
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _selectedRole == UserRole.admin
                                ? Colors.orange
                                : Colors.grey.shade300,
                            minimumSize: const Size.fromHeight(40),
                          ),
                          onPressed: () => setState(() => _selectedRole = UserRole.admin),
                          child: Text(
                            'Admin',
                            style: TextStyle(
                              color: _selectedRole == UserRole.admin
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Main content
          Expanded(
            flex: 3,
            child: Column(
              children: [
                // Header with Add button
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedRole == UserRole.kasir ? 'Daftar Kasir' : 'Daftar Admin',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      ElevatedButton.icon(
                        onPressed: () => _showUserDialog(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Tambah Pengguna'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),

                // User list
                Expanded(
                  child: Consumer<UserManagementProvider>(
                    builder: (context, provider, _) {
                      final filteredUsers = _selectedRole == UserRole.kasir
                          ? provider.kasirUsers
                          : provider.adminUsers;

                      if (filteredUsers.isEmpty) {
                        return Center(
                          child: Text(
                            'Tidak ada pengguna ${_selectedRole == UserRole.kasir ? 'kasir' : 'admin'}',
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredUsers.length,
                        itemBuilder: (context, index) {
                          final user = filteredUsers[index];
                          return _buildUserCard(context, user, provider);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  count.toString(),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(
    BuildContext context,
    User user,
    UserManagementProvider provider,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: user.role == UserRole.admin ? Colors.orange : Colors.blue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Icon(
                  user.role == UserRole.admin
                      ? Icons.admin_panel_settings
                      : Icons.person,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.username,
                    style: const TextStyle(fontSize: 11, color: Colors.blue, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.email,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _showUserDialog(context, user),
                  tooltip: 'Edit',
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _showDeleteDialog(context, user, provider),
                  tooltip: 'Hapus',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showUserDialog(BuildContext context, [User? user]) {
    final usernameController = TextEditingController(text: user?.username);
    final nameController = TextEditingController(text: user?.name);
    final emailController = TextEditingController(text: user?.email);
    final passwordController = TextEditingController(text: user?.password);
    UserRole selectedRole = user?.role ?? UserRole.kasir;
    bool showPassword = false;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(user == null ? 'Tambah Pengguna' : 'Edit Pengguna'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    hintText: 'Login username',
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Lengkap',
                    hintText: 'Nama panjang pengguna',
                    prefixIcon: Icon(Icons.badge),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Email pengguna',
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  obscureText: !showPassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Masukkan password',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(showPassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => showPassword = !showPassword),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButton<UserRole>(
                  value: selectedRole,
                  isExpanded: true,
                  items: [
                    DropdownMenuItem(
                      value: UserRole.kasir,
                      child: Row(
                        children: [
                          const Icon(Icons.person, color: Colors.blue),
                          const SizedBox(width: 8),
                          const Text('Kasir'),
                        ],
                      ),
                    ),
                    DropdownMenuItem(
                      value: UserRole.admin,
                      child: Row(
                        children: [
                          const Icon(Icons.admin_panel_settings, color: Colors.orange),
                          const SizedBox(width: 8),
                          const Text('Admin'),
                        ],
                      ),
                    ),
                  ],
                  onChanged: (role) {
                    if (role != null) setState(() => selectedRole = role);
                  },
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
              onPressed: () async {
                final provider = context.read<UserManagementProvider>();
                bool success;

                if (user == null) {
                  success = await provider.createUser(
                    usernameController.text,
                    nameController.text,
                    emailController.text,
                    passwordController.text,
                    selectedRole,
                  );
                } else {
                  success = await provider.updateUser(
                    user.id,
                    usernameController.text,
                    nameController.text,
                    emailController.text,
                    passwordController.text,
                    selectedRole,
                  );
                }

                if (!context.mounted) return;
                Navigator.pop(context);

                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(user == null ? 'Pengguna ditambahkan' : 'Pengguna diperbarui')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Gagal menyimpan pengguna')),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    User user,
    UserManagementProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Pengguna'),
        content: Text('Hapus pengguna ${user.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await provider.deleteUser(user.id);
              if (!context.mounted) return;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pengguna dihapus')),
              );
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
