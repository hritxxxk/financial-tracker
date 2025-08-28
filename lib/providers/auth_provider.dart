// lib/providers/auth_provider.dart

import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  // Simple placeholder provider with no authentication logic
  
  bool get isAuthenticated => true; // Always return true for now
  bool get isLoading => false;
  String? get errorMessage => null;
  
  // Empty methods for now
  Future<void> signInWithEmailAndPassword(String email, String password) async {}
  Future<void> registerWithEmailAndPassword(String email, String password) async {}
  Future<void> signInWithGoogle() async {}
  Future<void> signOut() async {}
  Future<void> sendPasswordResetEmail(String email) async {}
  
  // Notify listeners (though we're not really changing anything)
  void notify() {
    notifyListeners();
  }
}