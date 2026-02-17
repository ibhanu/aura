import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingController>(
      init: OnboardingController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: controller.currentPage > 0
                ? IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: controller.previousPage,
                  )
                : const SizedBox.shrink(),
          ),
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value:
                      (controller.currentPage + 1) / controller.titles.length,
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                      AuraTheme.primaryColor),
                ),
                const SizedBox(height: 48),
                Expanded(
                  child: PageView(
                    controller: controller.pageController,
                    onPageChanged: controller.onPageChanged,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildNameStep(context),
                      _buildBirthdayStep(context),
                      _buildGenderStep(context),
                      _buildInterestStep(context),
                      _buildPhotoStep(context),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: controller.nextPage,
                  child: Text(
                      controller.currentPage == controller.titles.length - 1
                          ? 'Finish'
                          : 'Next'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepContainer(BuildContext context, String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: 32),
        Expanded(child: child),
      ],
    );
  }

  Widget _buildNameStep(BuildContext context) {
    return _buildStepContainer(
      context,
      "What's your name?",
      const TextField(
        decoration: InputDecoration(
          hintText: "Enter your full name",
          border: UnderlineInputBorder(),
        ),
      ),
    );
  }

  Widget _buildBirthdayStep(BuildContext context) {
    return _buildStepContainer(
      context,
      "When's your birthday?",
      const Center(child: Text("Date Picker Placeholder")),
    );
  }

  Widget _buildGenderStep(BuildContext context) {
    return _buildStepContainer(
      context,
      "Identify as...",
      const Center(child: Text("Gender Selection Placeholder")),
    );
  }

  Widget _buildInterestStep(BuildContext context) {
    return _buildStepContainer(
      context,
      "Interested in...",
      const Center(child: Text("Interest Chips Placeholder")),
    );
  }

  Widget _buildPhotoStep(BuildContext context) {
    return _buildStepContainer(
      context,
      "Show yourself!",
      const Center(child: Text("Photo Upload Grid Placeholder")),
    );
  }
}
