import 'package:aura_mobile/core/res/theme.dart';
import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool newMatches = true;
  bool messages = true;
  bool superLikes = true;
  bool promotions = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuraTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        children: [
          _buildSectionHeader('Push Notifications'),
          _buildSwitch('New Matches', newMatches,
              (val) => setState(() => newMatches = val)),
          _buildSwitch(
              'Messages', messages, (val) => setState(() => messages = val)),
          _buildSwitch('Super Likes', superLikes,
              (val) => setState(() => superLikes = val)),
          const Divider(color: Colors.white10),
          _buildSectionHeader('Email Notifications'),
          _buildSwitch('Promotions & Offers', promotions,
              (val) => setState(() => promotions = val)),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'You can manage system-level notifications in your device settings.',
              style: TextStyle(color: Colors.white38, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
            color: Colors.white54, fontSize: 13, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSwitch(String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      activeColor: AuraTheme.primaryColor,
      title: Text(title, style: const TextStyle(color: Colors.white)),
      value: value,
      onChanged: onChanged,
    );
  }
}
