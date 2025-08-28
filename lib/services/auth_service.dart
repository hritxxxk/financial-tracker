// lib/services/auth_service.dart

// Minimal placeholder service with no authentication logic

class AuthService {
  // Always return null for current user (no user)
  get currentUser => null;
  
  // Empty stream that never emits
  get authStateChanges => const Stream.empty();
  
  // Empty methods that do nothing
  Future<String?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return null; // Success
  }
  
  Future<String?> registerWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return null; // Success
  }
  
  Future<String?> signInWithGoogle() async {
    return null; // Success
  }
  
  Future<void> signOut() async {}
  
  Future<String?> sendPasswordResetEmail(String email) async {
    return null; // Success
  }
}