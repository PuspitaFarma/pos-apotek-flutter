import 'package:flutter/foundation.dart';
import '../models/models.dart';
import 'user_management_provider.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoggedIn = false;
  UserManagementProvider? _userProvider;

  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  UserRole? get userRole => _user?.role;
  bool get isAdmin => _user?.role == UserRole.admin;
  bool get isKasir => _user?.role == UserRole.kasir;

  /// Set user management provider for credential validation
  void setUserProvider(UserManagementProvider provider) {
    _userProvider = provider;
  }

  /// Login dengan username, password, dan role validation
  Future<bool> login(String username, String password, UserRole selectedRole) async {
    try {
      if (username.isEmpty || password.isEmpty || password.length < 4) {
        return false;
      }

      // Get user from database
      User? loginUser = _userProvider?.users.firstWhere(
        (u) => u.username == username && u.password == password,
        orElse: () => null as dynamic,
      ) as User?;

      if (loginUser == null) {
        return false; // Invalid credentials
      }

      // Check if selected role matches user's actual role
      if (loginUser.role != selectedRole) {
        debugPrint('Role mismatch: User role ${loginUser.role} but selected ${selectedRole}');
        return false; // Role doesn't match
      }

      _user = loginUser;
      _isLoggedIn = true;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Login error: $e');
      return false;
    }
  }

  /// Logout
  void logout() {
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  /// Register user baru dengan role
  Future<bool> register(String username, String password, String confirmPassword, UserRole role) async {
    // Validasi
    if (username.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      return false;
    }

    if (password != confirmPassword) {
      return false;
    }

    if (password.length < 4) {
      return false;
    }

    // Simulasi register - bisa diganti dengan API call
    _user = User(
      id: '${role.toString()}_user_${DateTime.now().millisecondsSinceEpoch}',
      username: username,
      name: username,
      email: '$username@apotek.local',
      password: password,
      role: role,
      createdAt: DateTime.now(),
    );
    _isLoggedIn = true;
    notifyListeners();
    return true;
  }
}
