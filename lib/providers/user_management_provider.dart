import 'package:flutter/foundation.dart';
import '../models/models.dart';

class UserManagementProvider extends ChangeNotifier {
  final List<User> _users = [
    User(
      id: 'kasir_demo_1',
      username: 'budi_kasir',
      name: 'Budi Santoso',
      email: 'budi@apotek.local',
      password: 'kasir1234',
      role: UserRole.kasir,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    User(
      id: 'admin_demo_1',
      username: 'admin_apotek',
      name: 'Admin Apotek',
      email: 'admin@apotek.local',
      password: 'admin1234',
      role: UserRole.admin,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
  ];

  List<User> get users => _users;
  List<User> get kasirUsers => _users.where((u) => u.role == UserRole.kasir).toList();
  List<User> get adminUsers => _users.where((u) => u.role == UserRole.admin).toList();

  /// Create new user
  Future<bool> createUser(String username, String name, String email, String password, UserRole role) async {
    try {
      // Validate
      if (username.isEmpty || name.isEmpty || email.isEmpty || password.isEmpty) return false;
      
      // Check username uniqueness
      if (_users.any((u) => u.username == username)) return false;
      
      // Check email uniqueness
      if (_users.any((u) => u.email == email)) return false;

      final newUser = User(
        id: '${role.toString()}_user_${DateTime.now().millisecondsSinceEpoch}',
        username: username,
        name: name,
        email: email,
        password: password,
        role: role,
        createdAt: DateTime.now(),
      );

      _users.add(newUser);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error creating user: $e');
      return false;
    }
  }

  /// Update user
  Future<bool> updateUser(String id, String username, String name, String email, String password, UserRole role) async {
    try {
      final index = _users.indexWhere((u) => u.id == id);
      if (index < 0) return false;

      if (username.isEmpty || name.isEmpty || email.isEmpty || password.isEmpty) return false;

      // Check username uniqueness (excluding current user)
      if (_users.any((u) => u.username == username && u.id != id)) return false;

      // Check email uniqueness (excluding current user)
      if (_users.any((u) => u.email == email && u.id != id)) return false;

      final updatedUser = User(
        id: id,
        username: username,
        name: name,
        email: email,
        password: password,
        role: role,
        createdAt: _users[index].createdAt,
      );

      _users[index] = updatedUser;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error updating user: $e');
      return false;
    }
  }

  /// Delete user
  Future<bool> deleteUser(String id) async {
    try {
      _users.removeWhere((u) => u.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error deleting user: $e');
      return false;
    }
  }

  /// Get user by ID
  User? getUserById(String id) {
    try {
      return _users.firstWhere((u) => u.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get user count by role
  int getUserCountByRole(UserRole role) {
    return _users.where((u) => u.role == role).length;
  }
}
