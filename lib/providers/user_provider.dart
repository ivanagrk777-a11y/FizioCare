
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  String? _userId;
  String? _name;
  String? _email;
  String? _role;
  String? _token;

  String? get userId => _userId;
  String? get name => _name;
  String? get email => _email;
  String? get role => _role;
  String? get token => _token;

  bool get isLoggedIn => _token != null && _token!.isNotEmpty;

  bool get isAdmin => _role == 'admin';

  void setUser({
    required String userId,
    required String name,
    required String email,
    required String role,
    required String token,
  }) {
    _userId = userId;
    _name = name;
    _email = email;
    _role = role;
    _token = token;

    notifyListeners();
  }

  void logout() {
    _userId = null;
    _name = null;
    _email = null;
    _role = null;
    _token = null;

    notifyListeners();
  }
}
