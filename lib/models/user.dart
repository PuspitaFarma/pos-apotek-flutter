enum UserRole { kasir, admin }

class User {
  final String id;
  final String username;
  final String name;
  final String email;
  final String password;
  final UserRole role;
  final DateTime createdAt;

  User({
    required this.id,
    required this.username,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    required this.createdAt,
  });

  // Convert role to string for storage
  String get roleString => role == UserRole.kasir ? 'kasir' : 'admin';

  // Create user from stored data
  factory User.fromMap(Map<String, dynamic> data) {
    final roleStr = data['role'] as String? ?? 'kasir';
    return User(
      id: data['id'] ?? '',
      username: data['username'] ?? '',
      name: data['name'] ?? 'User',
      email: data['email'] ?? '',
      password: data['password'] ?? '',
      role: roleStr == 'admin' ? UserRole.admin : UserRole.kasir,
      createdAt: data['createdAt'] != null 
        ? DateTime.parse(data['createdAt']) 
        : DateTime.now(),
    );
  }

  // Convert to map for storage
  Map<String, dynamic> toMap() => {
    'id': id,
    'username': username,
    'name': name,
    'email': email,
    'password': password,
    'role': roleString,
    'createdAt': createdAt.toIso8601String(),
  };
}
