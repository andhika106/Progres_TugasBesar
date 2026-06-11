import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;

  bool login(String email, String password) {
    // Simulasi login sederhana tanpa backend
    if (email.isNotEmpty && password.length >= 6) {
      _currentUser = UserModel(
        name: "Budi Santoso",
        email: email,
        saldo: 150000,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void topUpSaldo(double amount) {
    if (_currentUser != null) {
      _currentUser = UserModel(
        name: _currentUser!.name,
        email: _currentUser!.email,
        saldo: _currentUser!.saldo + amount,
      );
      notifyListeners();
    }
  }
}