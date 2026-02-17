import 'package:aura_mobile/core/res/theme.dart';
import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuraTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AuraTheme.cardColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: Colors.white54),
                hintText: 'Search for help...',
                hintStyle: TextStyle(color: Colors.white38),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          _buildFAQItem('How do I verify my profile?',
              'To verify your profile, go to "Edit Profile" and tap the verification badge icon next to your photo.'),
          _buildFAQItem('What is Aura Premium?',
              'Aura Premium gives you unlimited likes, ability to rewind swipes, and see who likes you.'),
          _buildFAQItem('How do I unmatch someone?',
              'Open the chat with the user, tap the top-right menu, and select "Unmatch".'),
          _buildFAQItem('My location is wrong',
              'Make sure you have granted location permissions to Aura in your device settings.'),
          const SizedBox(height: 32),
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text('Contact Support',
                  style: TextStyle(color: AuraTheme.primaryColor)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AuraTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        title: Text(question,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500)),
        collapsedIconColor: Colors.white54,
        iconColor: AuraTheme.primaryColor,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(answer, style: const TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
