import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthService {
  Future<void> signInWithPhone(String phoneNumber);
  Future<User?> verifyOTP(String phoneNumber, String otp);
  Future<User?> signInWithGoogle();
  Future<User?> signInWithApple();
  Future<void> signOut();
  User? get currentUser;
  Stream<AuthState> get authStateChanges;
}
