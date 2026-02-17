import 'package:aura_mobile/core/res/routes.dart';
import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/auth/presentation/controllers/welcome_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WelcomeController>(
      init: WelcomeController(),
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              // Background Carousel
              Positioned.fill(
                child: PageView.builder(
                  controller: controller.backgroundPageController,
                  onPageChanged: controller.onBackgroundPageChanged,
                  itemCount: WelcomeController.infinitePageCount,
                  itemBuilder: (context, index) {
                    final feature =
                        controller.features[index % controller.features.length];
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: feature.imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              Container(color: AuraTheme.backgroundColor),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                AuraTheme.backgroundColor
                                    .withValues(alpha: 0.6),
                                AuraTheme.backgroundColor,
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 60.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Animated Text Content with PageView
                    SizedBox(
                      height: 250, // Increased height to prevent clipping
                      child: PageView.builder(
                        controller: controller.textPageController,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: WelcomeController.infinitePageCount,
                        itemBuilder: (context, index) {
                          final feature = controller
                              .features[index % controller.features.length];
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                feature.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineLarge
                                    ?.copyWith(
                                      fontSize: 48,
                                      height: 1.1,
                                    ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                feature.description,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: Colors.white70,
                                    ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Page Indicators
                    Row(
                      children: List.generate(
                        controller.features.length,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 8),
                          height: 4,
                          width: controller.featureIndex == index ? 24 : 8,
                          decoration: BoxDecoration(
                            color: controller.featureIndex == index
                                ? AuraTheme.primaryColor
                                : Colors.white24,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 48),

                    ElevatedButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.login);
                      },
                      child: const Text('Get Started'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
