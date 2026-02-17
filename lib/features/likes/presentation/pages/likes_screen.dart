import 'dart:ui';

import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/home/domain/models/profile_model.dart';
import 'package:aura_mobile/features/likes/presentation/controllers/likes_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LikesScreen extends StatelessWidget {
  const LikesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LikesController>(
      init: LikesController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AuraTheme.backgroundColor,
          appBar: _buildAppBar(context, controller),
          body: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: _buildHeader(controller),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: _buildLikesGrid(controller),
                  ),
                  // Add extra padding at bottom for FAB or just visual breathing room
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
              if (!controller.isPremium.value)
                Positioned(
                  bottom: 30,
                  left: 16,
                  right: 16,
                  child: _buildPremiumCTA(controller),
                ),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, LikesController controller) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      title: const Text(
        'Likes',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),
      actions: [
        // Hidden dev button to toggle premium
        GestureDetector(
          onLongPress: controller.togglePremium,
          child: Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.diamond,
                  color:
                      controller.isPremium.value ? Colors.amber : Colors.grey,
                  size: 20,
                ),
                if (controller.isPremium.value) ...[
                  const SizedBox(width: 4),
                  const Text(
                    'PRO',
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(LikesController controller) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '${controller.likes.length} ',
                  style: const TextStyle(
                    color: AuraTheme.primaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const TextSpan(
                  text: 'people like you',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'See who likes you and match with them instantly.',
            style: TextStyle(color: Colors.white38, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildLikesGrid(LikesController controller) {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75, // Taller cards
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return _LikeCard(
            profile: controller.likes[index],
            isPremium: controller.isPremium.value,
          );
        },
        childCount: controller.likes.length,
      ),
    );
  }

  Widget _buildPremiumCTA(LikesController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AuraTheme.cardColor,
        borderRadius: BorderRadius.circular(24),
        border:
            Border.all(color: AuraTheme.primaryColor.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: AuraTheme.primaryColor.withValues(alpha: 0.15),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AuraTheme.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.bolt, color: AuraTheme.primaryColor),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'See who likes you',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'Upgrade to Aura Gold to unblur',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: controller.togglePremium, // Mocking purchase
            style: ElevatedButton.styleFrom(
              backgroundColor: AuraTheme.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child: const Text('Unlock Now'),
          ),
        ],
      ),
    );
  }
}

class _LikeCard extends StatelessWidget {
  final DiscoveryProfile profile;
  final bool isPremium;

  const _LikeCard({
    required this.profile,
    required this.isPremium,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image Layer
          ImageFiltered(
            imageFilter: ImageFilter.blur(
              sigmaX: isPremium ? 0 : 12,
              sigmaY: isPremium ? 0 : 12,
            ),
            child: CachedNetworkImage(
              imageUrl: profile.images.first,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: Colors.grey[900]),
              errorWidget: (context, url, error) =>
                  Container(color: Colors.grey[900]),
            ),
          ),

          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: isPremium ? 0.7 : 0.3),
                ],
                stops: const [0.6, 1.0],
              ),
            ),
          ),

          // Content Layer (Premium)
          if (isPremium)
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${profile.name}, ${profile.age}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          shadows: [Shadow(blurRadius: 2, color: Colors.black)],
                        ),
                      ),
                      const SizedBox(width: 4),
                      if (profile.id == '1' ||
                          profile.id == '101') // Example condition
                        const Icon(Icons.verified,
                            color: Colors.blue, size: 14),
                    ],
                  ),
                  if (profile.job.isNotEmpty)
                    Text(
                      profile.job,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        shadows: [Shadow(blurRadius: 2, color: Colors.black)],
                      ),
                    ),
                ],
              ),
            ),

          // Content Layer (Freemium - Center ? icon)
          if (!isPremium)
            const Center(
              child: Icon(
                Icons.favorite,
                color: Colors.white54,
                size: 32,
              ),
            ),

          // Online Indicator (Optional)
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
