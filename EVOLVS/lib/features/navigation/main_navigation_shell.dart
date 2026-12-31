import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_shared.dart';
import '../home/home_screen.dart';
import '../discover/discover_screen.dart';
import '../profile/profile_screen.dart';

import 'glass_navigation_bar.dart';
import 'navigation_controller.dart';
import '../../app/routes/app_routes.dart';
import '../chat/chat_screen.dart';
import '../profile/widgets/profile_header.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  final NavigationController controller = Get.find<NavigationController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final currentIndex = controller.currentIndex.value;

      return Scaffold(
        extendBody: true,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              if (currentIndex == 2)
                const ProfileHeader()
              else if (currentIndex != 3)
                _buildTopHeader(isHome: currentIndex == 0),
              Expanded(
                child: IndexedStack(
                  index: currentIndex,
                  children: [
                    const HomeScreen(),
                    const DiscoverScreen(),
                    const ProfileScreen(),
                    if (currentIndex == 3)
                      const ChatScreen()
                    else
                      const SizedBox.shrink(),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: GlassNavigationBar(
          currentIndex: currentIndex,
          onSelect: controller.changeTab,
        ),
      );
    });
  }

  Widget _buildTopHeader({required bool isHome}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.pureWhite,
        border: Border(
          bottom: BorderSide(color: AppColors.cardBorder, width: 1),
        ),
      ),
      child: Row(
        children: [
          const EvolvsLogo(),
          if (isHome) ...[
            const SizedBox(width: 8),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () => Get.toNamed(AppRoutes.learning),
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.purpleChipBg,
                    foregroundColor: AppColors.accentPurple,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: const Icon(Icons.menu_book_rounded, size: 18),
                  label: const Text(
                    'My Learning',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Notifications',
              onPressed: () => Get.toNamed(AppRoutes.notifications),
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.textBlack,
                size: 24,
              ),
            ),
          ],
          // PopupMenuButton<_HeaderAction>(
          //   tooltip: 'Options',
          //   onSelected: _onHeaderAction,
          //   itemBuilder: (_) => const [
          //     PopupMenuItem(
          //       value: _HeaderAction.learning,
          //       child: Text('My Learning'),
          //     ),
          //     PopupMenuItem(
          //       value: _HeaderAction.signOut,
          //       child: Text('Sign out'),
          //     ),
          //   ],
          //
          // ),
        ],
      ),
    );
  }

  // Future<void> _onHeaderAction(_HeaderAction action) async {
  //   if (action == _HeaderAction.learning) {
  //     Get.toNamed(AppRoutes.learning);
  //     return;
  //   }
  //
  //   final auth = AuthApiService();
  //   try {
  //     await auth.logout();
  //   } catch (_) {
  //     // Keep the existing sign-out navigation if the request fails.
  //   } finally {
  //     auth.dispose();
  //   }
  //
  //   if (mounted) {
  //     Get.offAllNamed(AppRoutes.auth, arguments: {'isLogin': true});
  //   }
  // }
}
