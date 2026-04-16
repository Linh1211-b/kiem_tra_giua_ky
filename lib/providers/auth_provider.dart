import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  String? _username;

  bool get isLoggedIn => _isLoggedIn;
  String? get username => _username;

  // Giả lập danh sách người dùng
  final Map<String, String> _users = {
    'admin': '123456',
    'linh': '20223398',
  };

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Giả lập chờ xử lý
    if (_users.containsKey(username) && _users[username] == password) {
      _isLoggedIn = true;
      _username = username;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (_users.containsKey(username)) {
      return false; // User already exists
    }
    _users[username] = password;
    return true;
  }

  void logout() {
    _isLoggedIn = false;
    _username = null;
    notifyListeners();
  }
}
