import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/auth/presentation/controllers/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized
    Get.put(SplashController());

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              AuraTheme.primaryColor.withValues(alpha: 0.2),
              AuraTheme.backgroundColor,
            ],
            center: Alignment.center,
            radius: 1.0,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 80,
              color: AuraTheme.primaryColor,
            ).animate().fade(duration: 800.ms).scale(
                delay: 200.ms, duration: 800.ms, curve: Curves.elasticOut),
            const SizedBox(height: 24),
            Text(
              'AURA',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    letterSpacing: 10,
                  ),
            )
                .animate()
                .fade(delay: 500.ms, duration: 800.ms)
                .slideY(begin: 0.3, end: 0, delay: 500.ms),
          ],
        ),
      ),
    );
  }
}
