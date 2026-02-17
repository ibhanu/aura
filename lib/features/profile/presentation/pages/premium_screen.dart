import 'package:aura_mobile/core/res/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PremiumSubscriptionScreen extends StatelessWidget {
  const PremiumSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuraTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Aura Premium'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Header Hero
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AuraTheme.secondaryColor.withValues(alpha: 0.3),
                    Colors.transparent
                  ],
                  radius: 0.7,
                ),
              ),
              child: const Icon(Icons.diamond,
                  size: 80, color: AuraTheme.secondaryColor),
            ),
            const Text(
              'Unlock Aura Gold',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'See who likes you & more!',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),

            const SizedBox(height: 40),

            // Features
            _buildFeatureItem(Icons.visibility, 'See who likes you'),
            _buildFeatureItem(Icons.favorite, 'Unlimited Likes'),
            _buildFeatureItem(Icons.undo, 'Rewind your last swipe'),
            _buildFeatureItem(Icons.location_on, 'Passport to any location'),
            _buildFeatureItem(Icons.star, '5 Super Likes per day'),

            const SizedBox(height: 40),

            // Plans Carousel
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildPlanCard('1 Month', '\$9.99/mo', false),
                  _buildPlanCard('6 Months', '\$5.99/mo', true),
                  _buildPlanCard('12 Months', '\$3.99/mo', false),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Subscribe Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    Get.snackbar(
                      'Coming Soon',
                      'Payments are not yet integrated.',
                      backgroundColor: AuraTheme.secondaryColor,
                      colorText: Colors.white,
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AuraTheme.secondaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'CONTINUE',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Recurring billing, cancel anytime.',
              style: TextStyle(color: Colors.white38, fontSize: 12),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AuraTheme.secondaryColor, size: 24),
          const SizedBox(width: 16),
          Text(text, style: const TextStyle(fontSize: 16, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildPlanCard(String duration, String price, bool isBestValue) {
    return Stack(
      children: [
        Container(
          width: 140,
          margin: const EdgeInsets.only(right: 12, top: 12),
          decoration: BoxDecoration(
            color: AuraTheme.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: isBestValue
                ? Border.all(color: AuraTheme.secondaryColor, width: 2)
                : Border.all(color: Colors.transparent),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                duration,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                price,
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ],
          ),
        ),
        if (isBestValue)
          Positioned(
            top: 0,
            left: 0,
            right: 12, // match margin
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AuraTheme.secondaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('BEST VALUE',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ),
            ),
          ),
      ],
    );
  }
}
