import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/chat/presentation/pages/chat_list_screen.dart';
import 'package:aura_mobile/features/home/presentation/controllers/navigation_controller.dart';
import 'package:aura_mobile/features/home/presentation/pages/home_screen.dart';
import 'package:aura_mobile/features/likes/presentation/pages/likes_screen.dart';
import 'package:aura_mobile/features/profile/presentation/pages/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainNavigationContainer extends StatelessWidget {
  const MainNavigationContainer({super.key});

  final List<Widget> _pages = const [
    HomeScreen(),
    LikesScreen(),
    ChatListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NavigationController>(
      init: NavigationController(),
      builder: (controller) {
        return Scaffold(
          body: _pages[controller.selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: AuraTheme.backgroundColor,
            selectedItemColor: AuraTheme.primaryColor,
            unselectedItemColor: Colors.white24,
            currentIndex: controller.selectedIndex,
            onTap: controller.changeIndex,
            type: BottomNavigationBarType.fixed,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.explore), label: 'Discover'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.favorite), label: 'Likes'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.chat_bubble), label: 'Chat'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        );
      },
    );
  }
}
