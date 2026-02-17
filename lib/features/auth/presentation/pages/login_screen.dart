import 'package:aura_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(
      init: AuthController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                if (controller.isOTPRequested) {
                  controller.isOTPRequested = false;
                  controller.update();
                } else {
                  Get.back();
                }
              },
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.isOTPRequested
                      ? 'Verify Account'
                      : 'Welcome to AURA',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  controller.isOTPRequested
                      ? 'Enter the code sent to ${controller.phoneController.text}'
                      : 'Sign in to discover your frequency.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                      ),
                ),
                const SizedBox(height: 48),
                controller.isOTPRequested
                    ? _buildOTPField(controller)
                    : _buildPhoneField(controller),
                const SizedBox(height: 32),
                _buildLoginButton(controller),
                const SizedBox(height: 48),
                _buildDivider(),
                const SizedBox(height: 48),
                _buildSocialButtons(controller),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPhoneField(AuthController controller) {
    return TextField(
      controller: controller.phoneController,
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(
        labelText: 'Phone Number',
        hintText: '+1 123 456 7890',
        prefixIcon: Icon(Icons.phone_outlined),
      ),
    );
  }

  Widget _buildOTPField(AuthController controller) {
    return TextField(
      controller: controller.otpController,
      keyboardType: TextInputType.number,
      maxLength: 6,
      decoration: const InputDecoration(
        labelText: 'Verification Code',
        hintText: '123456',
        prefixIcon: Icon(Icons.lock_outline),
      ),
    );
  }

  Widget _buildLoginButton(AuthController controller) {
    return ElevatedButton(
      onPressed: controller.isLoading
          ? null
          : () {
              if (controller.isOTPRequested) {
                controller.verifyOTP();
              } else {
                controller.signInWithPhone();
              }
            },
      child: controller.isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : Text(controller.isOTPRequested ? 'Verify & Continue' : 'Get OTP'),
    );
  }

  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(child: Divider(color: Colors.white24)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child:
              Text('or continue with', style: TextStyle(color: Colors.white38)),
        ),
        Expanded(child: Divider(color: Colors.white24)),
      ],
    );
  }

  Widget _buildSocialButtons(AuthController controller) {
    return Column(
      children: [
        _socialButton(
          'Continue with Google',
          'https://upload.wikimedia.org/wikipedia/commons/c/c1/Google_Logo.png', // Temporary mock icon path or just use Icon
          Icons.login, // Placeholder icon
          onPressed: () => controller.signInWithGoogle(),
        ),
        const SizedBox(height: 16),
        _socialButton(
          'Continue with Apple',
          '',
          Icons.apple,
          onPressed: () => controller.signInWithApple(),
        ),
      ],
    );
  }

  Widget _socialButton(String label, String iconUrl, IconData icon,
      {required VoidCallback onPressed}) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        side: const BorderSide(color: Colors.white24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
