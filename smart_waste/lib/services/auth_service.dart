import '../models/user_model.dart';

class AuthService {
  static User? _currentUser;

  static Future<User?> login(
      String email, String password, UserRole role) async {
    // Simulate API call delay
    await Future.delayed(Duration(seconds: 2));

    // Mock authentication - in real app, call your API
    if (email.isNotEmpty && password.length >= 6) {
      _currentUser = User(
        id: '1',
        name: _getNameFromEmail(email),
        email: email,
        role: role,
        phone: '+1 (555) 123-4567',
        department: 'Waste Management',
      );
      return _currentUser;
    }
    return null;
  }

  static Future<void> logout() async {
    _currentUser = null;
  }

  static Future<void> signOut() async {
    // Simulate API call delay
    await Future.delayed(Duration(milliseconds: 500));
    _currentUser = null;
  }

  static Future<User?> getCurrentUser() async {
    // In real app, check stored token and validate with server
    return _currentUser;
  }

  static Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
    required String department,
  }) async {
    // Simulate API call delay
    await Future.delayed(Duration(seconds: 1));

    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        name: name,
        email: email,
        phone: phone,
        department: department,
      );
    }
  }

  static String _getNameFromEmail(String email) {
    final name = email.split('@')[0];
    return name
        .split('.')
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }
}
