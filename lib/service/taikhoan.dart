// lib/services/auth_service.dart
class UserModel {
  final String id;
  final String name;
  final String email;
  final String password;
  final String role;
  final String? avatar;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    this.avatar,
  });
}

class AuthService {
  final List<UserModel> users = [
    UserModel(
      id: '1',
      name: 'Duy',
      email: 'duy@gmail.com',
      password: '123',
      role: 'user',   // user
      avatar: null,
    ),
    UserModel(
      id: '2',
      name: 'Admin',
      email: 'admin@gmail.com',
      password: '123',
      role: 'admin', //  admin
      avatar: null,
    ),
  ];

  // Xác thực trực tiếp (không cần await)
  Future<UserModel?> login(String email, String password) async {
    // 1 chút delay cho cảm giác thật
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return users.firstWhere(
        (u) => u.email == email && u.password == password,
      );
    } catch (e) {
      return null;
    }
  }
}
