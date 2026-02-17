import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/services/auth_service.dart';

class AuthServiceImpl implements AuthService {
  final SupabaseClient _supabase;

  AuthServiceImpl(this._supabase);

  @override
  Future<void> signInWithPhone(String phoneNumber) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Future<User?> verifyOTP(String phoneNumber, String otp) async {
    // Simulate OTP verification
    await Future.delayed(const Duration(seconds: 1));
    return null; // Mocking success but returning null for now as it's a dummy
  }

  @override
  Future<User?> signInWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    return null;
  }

  @override
  Future<User?> signInWithApple() async {
    await Future.delayed(const Duration(seconds: 1));
    return null;
  }

  @override
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  @override
  User? get currentUser => _supabase.auth.currentUser;

  @override
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;
}
