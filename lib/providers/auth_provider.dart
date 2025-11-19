import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  User? user;

  Future<void> login(String email, String password) async {
    user = await _authService.signIn(email, password);
    notifyListeners();
  }

  Future<void> register(String email, String password) async {
    user = await _authService.register(email, password);
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.signOut();
    user = null;
    notifyListeners();
  }
}
