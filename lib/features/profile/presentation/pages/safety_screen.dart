import 'package:aura_mobile/core/res/theme.dart';
import 'package:flutter/material.dart';

class SafetyPrivacyScreen extends StatelessWidget {
  const SafetyPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuraTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Safety & Privacy'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Community Guidelines',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          _buildInfoCard(Icons.verified_user_outlined, 'Safety Tips',
              'Never share financial info. Meet in public places. Tell a friend where you are going.'),
          _buildInfoCard(Icons.block, 'Reporting & Blocking',
              'We have zero tolerance for harassment. Report behavior that violates our policies immediately.'),
          const SizedBox(height: 32),
          const Text(
            'Settings',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          _buildSettingTile('Show my distance', true),
          _buildSettingTile('Show me in discovery', true),
          _buildSettingTile('Read Receipts', false),
          const SizedBox(height: 32),
          ListTile(
            title: const Text('Blocked Users',
                style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.arrow_forward_ios,
                color: Colors.white54, size: 16),
            onTap: () {},
          ),
          ListTile(
            title: const Text('Privacy Center',
                style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.arrow_forward_ios,
                color: Colors.white54, size: 16),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String body) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AuraTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AuraTheme.primaryColor),
              const SizedBox(width: 8),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ],
          ),
          const SizedBox(height: 8),
          Text(body,
              style: const TextStyle(color: Colors.white70, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildSettingTile(String title, bool value) {
    return SwitchListTile(
      activeColor: AuraTheme.primaryColor,
      title: Text(title, style: const TextStyle(color: Colors.white)),
      value: value,
      onChanged: (val) {},
    );
  }
}
