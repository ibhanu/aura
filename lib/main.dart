import 'package:aura_mobile/core/di/injection.dart' as di;
import 'package:aura_mobile/features/auth/presentation/pages/login_screen.dart';
import 'package:aura_mobile/features/auth/presentation/pages/welcome_screen.dart';
import 'package:aura_mobile/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/res/routes.dart';
import 'core/res/theme.dart';
import 'features/auth/presentation/pages/splash_screen.dart';
import 'features/home/presentation/pages/main_navigation_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: Replace with your actual Supabase credentials
  final supabase = await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL',
    anonKey: 'YOUR_SUPABASE_ANON_KEY',
  );

  await di.init(supabase.client);

  runApp(const AuraApp());
}

class AuraApp extends StatelessWidget {
  const AuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Aura',
      debugShowCheckedModeBanner: false,
      theme: AuraTheme.darkTheme,
      initialRoute: AppRoutes.splash,
      getPages: [
        GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
        GetPage(name: AppRoutes.welcome, page: () => const WelcomeScreen()),
        GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
        GetPage(
            name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
        GetPage(
            name: AppRoutes.home, page: () => const MainNavigationContainer()),
      ],
    );
  }
}
