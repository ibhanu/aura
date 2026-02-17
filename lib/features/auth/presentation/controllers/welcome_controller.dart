import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeatureItem {
  final String title;
  final String description;
  final String imageUrl;

  FeatureItem({
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

class WelcomeController extends GetxController {
  static const int infinitePageCount = 10000;
  late final PageController backgroundPageController;
  late final PageController textPageController;
  int currentPage = 0;
  Timer? _timer;

  final List<FeatureItem> features = [
    FeatureItem(
      title: 'Find your\ninner glow.',
      description:
          'A premium space for authentic connections and deep energy matching.',
      imageUrl:
          'https://images.unsplash.com/photo-1516575150278-77136aed6920?q=80&w=1000&auto=format&fit=crop',
    ),
    FeatureItem(
      title: 'Match your\nfrequency.',
      description:
          'Discover people who resonate with your true self and intentions.',
      imageUrl:
          'https://images.unsplash.com/photo-1506126613408-eca07ce68773?q=80&w=1000&auto=format&fit=crop',
    ),
    FeatureItem(
      title: 'Deep energy\nmatching.',
      description:
          'Our algorithms prioritize meaningful resonance over surface attraction.',
      imageUrl:
          'https://images.unsplash.com/photo-1516062423079-7ca13cdc7f5a?q=80&w=1000&auto=format&fit=crop',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    const initialPage = 0;
    currentPage = initialPage;
    backgroundPageController = PageController(initialPage: initialPage);
    textPageController = PageController(initialPage: initialPage);
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (backgroundPageController.hasClients) {
        currentPage++;
        _syncPageControllers();
        update();
      }
    });
  }

  void _syncPageControllers() {
    const duration = Duration(milliseconds: 800);
    const curve = Curves.easeInOutCubic;

    backgroundPageController.animateToPage(
      currentPage,
      duration: duration,
      curve: curve,
    );
    textPageController.animateToPage(
      currentPage,
      duration: duration,
      curve: curve,
    );
  }

  void onBackgroundPageChanged(int index) {
    if (currentPage != index) {
      currentPage = index;
      update();
      if (textPageController.hasClients &&
          textPageController.page?.round() != index) {
        textPageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      }
    }
  }

  int get featureIndex => currentPage % features.length;

  @override
  void onClose() {
    _timer?.cancel();
    backgroundPageController.dispose();
    textPageController.dispose();
    super.onClose();
  }
}
