import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:aura_mobile/features/profile/presentation/controllers/profile_controller.dart';
import 'package:aura_mobile/features/profile/presentation/pages/edit_profile_screen.dart';
import 'package:aura_mobile/features/profile/presentation/pages/help_support_screen.dart';
import 'package:aura_mobile/features/profile/presentation/pages/notification_settings_screen.dart';
import 'package:aura_mobile/features/profile/presentation/pages/premium_screen.dart';
import 'package:aura_mobile/features/profile/presentation/pages/safety_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure AuthController is available for logout
    final AuthController authController = Get.put(AuthController());

    return GetBuilder<ProfileController>(
      init: ProfileController(),
      builder: (controller) {
        final user = controller.currentUser.value;
        return Scaffold(
          backgroundColor: AuraTheme.backgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: const Text('Profile'),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: () {
                  // Navigate to settings
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AuraTheme.primaryColor, width: 2),
                        ),
                        child: CircleAvatar(
                          radius: 70,
                          backgroundImage: CachedNetworkImageProvider(
                              user.images.isNotEmpty
                                  ? user.images.first
                                  : 'https://i.pravatar.cc/150'),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.to(() => const EditProfileScreen()),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: AuraTheme.auraGradient,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AuraTheme.backgroundColor, width: 4),
                          ),
                          child: const Icon(Icons.edit,
                              size: 20, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text('${user.name}, ${user.age}',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(user.job,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Colors.white54)),

                const SizedBox(height: 32),

                // Completion Meter (Visual candy)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AuraTheme.cardColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        CircularProgressIndicator(
                          value: 0.85,
                          backgroundColor: Colors.white10,
                          color: AuraTheme.secondaryColor,
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Profile Completion',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              Text('85% Complete',
                                  style: TextStyle(
                                      color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                        TextButton(
                            onPressed: () =>
                                Get.to(() => const EditProfileScreen()),
                            child: const Text('Complete')),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),
                _buildProfileSection(context, Icons.credit_card_outlined,
                    'Premium & Subscriptions',
                    subtitle: 'Get Aura Gold',
                    onTap: () =>
                        Get.to(() => const PremiumSubscriptionScreen())),
                _buildProfileSection(
                    context, Icons.security_outlined, 'Safety & Privacy',
                    onTap: () => Get.to(() => const SafetyPrivacyScreen())),
                _buildProfileSection(
                    context, Icons.notifications_outlined, 'Notifications',
                    onTap: () =>
                        Get.to(() => const NotificationSettingsScreen())),
                _buildProfileSection(
                    context, Icons.help_outline, 'Help & Support',
                    onTap: () => Get.to(() => const HelpSupportScreen())),
                const SizedBox(height: 32),
                TextButton(
                  onPressed: () => authController.signOut(),
                  child: const Text('Log Out',
                      style: TextStyle(color: Colors.redAccent, fontSize: 16)),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileSection(BuildContext context, IconData icon, String title,
      {String? subtitle, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: AuraTheme.cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.white)),
            title: Text(title,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: subtitle != null
                ? Text(subtitle,
                    style: const TextStyle(
                        color: AuraTheme.primaryColor, fontSize: 12))
                : null,
            trailing: const Icon(Icons.chevron_right, color: Colors.white24),
          ),
        ),
      ),
    );
  }
}
