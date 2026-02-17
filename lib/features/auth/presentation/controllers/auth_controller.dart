import 'package:aura_mobile/core/di/injection.dart';
import 'package:aura_mobile/core/res/routes.dart';
import 'package:aura_mobile/features/auth/domain/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final AuthService _authService = sl<AuthService>();

  bool isLoading = false;
  String? error;

  bool isOTPRequested = false;

  final phoneController = TextEditingController();
  final otpController = TextEditingController();

  @override
  void onClose() {
    phoneController.dispose();
    otpController.dispose();
    super.onClose();
  }

  Future<void> signInWithPhone() async {
    final phoneNumber = phoneController.text.trim();
    if (phoneNumber.isEmpty) return;

    isLoading = true;
    error = null;
    update();
    try {
      await _authService.signInWithPhone(phoneNumber);
      isOTPRequested = true;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> verifyOTP() async {
    final phoneNumber = phoneController.text.trim();
    final otp = otpController.text.trim();
    if (otp.isEmpty) return;

    isLoading = true;
    error = null;
    update();
    try {
      await _authService.verifyOTP(phoneNumber, otp);
      // Dummy success: navigate to home
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> signInWithGoogle() async {
    isLoading = true;
    error = null;
    update();
    try {
      await _authService.signInWithGoogle();
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> signInWithApple() async {
    isLoading = true;
    error = null;
    update();
    try {
      await _authService.signInWithApple();
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    Get.offAllNamed(AppRoutes.welcome);
  }
}
