import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/home/domain/models/profile_model.dart';
import 'package:aura_mobile/features/home/presentation/controllers/home_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  int currentImageIndex = 0;
  final int totalImages;

  ProfileController({required this.totalImages});

  void nextImage() {
    if (currentImageIndex < totalImages - 1) {
      currentImageIndex++;
      update();
    }
  }

  void previousImage() {
    if (currentImageIndex > 0) {
      currentImageIndex--;
      update();
    }
  }
}

class ProfileDetailsScreen extends StatelessWidget {
  final DiscoveryProfile profile;
  final String heroTag;

  const ProfileDetailsScreen({
    super.key,
    required this.profile,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      init: ProfileController(totalImages: profile.images.length),
      builder: (profileController) {
        return Scaffold(
          body: Stack(
            children: [
              // Gallery
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: MediaQuery.of(context).size.height * 0.4,
                child: GestureDetector(
                  onTapUp: (details) {
                    final width = MediaQuery.of(context).size.width;
                    if (details.localPosition.dx < width / 2) {
                      profileController.previousImage();
                    } else {
                      profileController.nextImage();
                    }
                  },
                  child: Hero(
                    tag: heroTag,
                    child: Material(
                      color: Colors.black, // Background for contain fit
                      child: CachedNetworkImage(
                        imageUrl:
                            profile.images[profileController.currentImageIndex],
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),

              // Image Indicators (Numeric)
              Positioned(
                top: MediaQuery.of(context).padding.top + 20,
                right: 20,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white24, width: 0.5),
                  ),
                  child: Text(
                    '${profileController.currentImageIndex + 1}/${profile.images.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),

              // Back Button (Floating)
              Positioned(
                top: MediaQuery.of(context).padding.top + 20,
                left: 20,
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white24, width: 0.5),
                    ),
                    child:
                        const Icon(Icons.close, color: Colors.white, size: 24),
                  ),
                ),
              ),

              // Content
              LayoutBuilder(
                builder: (context, constraints) {
                  final topPadding = MediaQuery.of(context).padding.top;
                  // Reserve space for back button (20 padding + 40 height + 20 margin)
                  final reservedTopSpace = topPadding + 80;
                  final maxChildSize =
                      (constraints.maxHeight - reservedTopSpace) /
                          constraints.maxHeight;

                  return DraggableScrollableSheet(
                    initialChildSize: 0.4,
                    minChildSize: 0.4,
                    maxChildSize: maxChildSize.clamp(0.4, 1.0),
                    builder: (context, scrollController) {
                      return Container(
                        decoration: const BoxDecoration(
                          color: AuraTheme.backgroundColor,
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(32)),
                        ),
                        child: ListView(
                          controller: scrollController,
                          physics: const ClampingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 16),
                          children: [
                            // Fixed Header Area (Just Drag Handle)
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              child: Center(
                                child: Container(
                                  width: 40,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: Colors.white12,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${profile.name}, ${profile.age}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    Text(
                                      profile.job,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            color: Colors.white70,
                                          ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white12,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(Icons.share_outlined,
                                      color: Colors.white),
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                            _buildSectionTitle('Bio'),
                            const SizedBox(height: 12),
                            Text(
                              profile.bio,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    color: Colors.white70,
                                    height: 1.5,
                                  ),
                            ),
                            const SizedBox(height: 32),
                            _buildSectionTitle('Interests'),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: profile.interests
                                  .map((interest) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AuraTheme.primaryColor
                                              .withValues(alpha: 0.1),
                                          border: Border.all(
                                            color: AuraTheme.primaryColor
                                                .withValues(alpha: 0.3),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          interest,
                                          style: const TextStyle(
                                            color: AuraTheme.primaryColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ))
                                  .toList(),
                            ),
                            const SizedBox(height: 32),
                            _buildSectionTitle('Stats'),
                            const SizedBox(height: 12),
                            GridView.count(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 2.5,
                              children: profile.stats.entries.map((entry) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  decoration: BoxDecoration(
                                    color: AuraTheme.cardColor,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.info_outline,
                                          size: 16, color: Colors.white38),
                                      const SizedBox(width: 12),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          getStatKey(entry.key),
                                          Text(
                                            entry.value,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 32),
                            _buildSectionTitle('Looking For'),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white12,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                profile.lookingFor,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontStyle: FontStyle.italic,
                                  height: 1.4,
                                ),
                              ),
                            ),
                            const SizedBox(height: 100), // Space for FABs
                          ],
                        ),
                      );
                    },
                  );
                },
              ),

              // Action Buttons
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,
                child: Material(
                  color: Colors.transparent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _circleButton(Icons.close, Colors.white12, Colors.white,
                          tag: 'dislike_button', onTap: () {
                        Get.find<HomeController>().swipeLeft();
                        Get.back();
                      }),
                      const SizedBox(width: 24),
                      _circleButton(
                          Icons.favorite, AuraTheme.primaryColor, Colors.white,
                          tag: 'like_button', size: 70, onTap: () {
                        Get.find<HomeController>().swipeRight();
                        Get.back();
                      }),
                      const SizedBox(width: 24),
                      _circleButton(
                          Icons.star,
                          Colors.blueAccent.withValues(alpha: 0.2),
                          tag: 'superlike_button',
                          Colors.blueAccent, onTap: () {
                        Get.find<HomeController>().superLike();
                        Get.back();
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget getStatKey(String key) {
    return Text(
      key,
      style: const TextStyle(
        color: Colors.white38,
        fontSize: 10,
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _circleButton(IconData icon, Color bg, Color iconColor,
      {double size = 60, String? tag, required VoidCallback onTap}) {
    final button = GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: bg.withValues(alpha: 0.3),
              blurRadius: 10,
              spreadRadius: 2,
            )
          ],
        ),
        child: Icon(icon, color: iconColor, size: size * 0.5),
      ),
    );

    if (tag != null) {
      return Hero(tag: tag, child: button);
    }
    return button;
  }
}
