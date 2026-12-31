import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_shared.dart';
import '../home/home_screen.dart';
import '../discover/discover_screen.dart';
import '../profile/profile_screen.dart';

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
              else
                _buildTopHeader(),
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
        bottomNavigationBar: _buildBottomNavigationBar(currentIndex),
      );
    });
  }

  Widget _buildTopHeader() {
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
          const Spacer(),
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

  Widget _buildBottomNavigationBar(int currentIndex) {
    final shape = BorderRadius.circular(30);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: shape,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x220F172A),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: shape,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: shape,
                      border: Border.all(color: Colors.white),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xEFFFFFFF), Color(0xB8F4F0FF)],
                      ),
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 7,
                        ),
                        child: Row(
                          children: [
                            _buildNavItem(
                              label: 'Home',
                              selected: currentIndex == 0,
                              icon: currentIndex == 0
                                  ? Icons.home_rounded
                                  : Icons.home_outlined,
                              onTap: () => controller.changeTab(0),
                            ),
                            _buildNavItem(
                              label: 'Chat',
                              selected: currentIndex == 3,
                              icon: Icons.chat_bubble_outline_rounded,
                              onTap: () => controller.changeTab(3),
                            ),
                            _buildNavItem(
                              label: 'Discover',
                              selected: currentIndex == 1,
                              icon: currentIndex == 1
                                  ? Icons.explore
                                  : Icons.explore_outlined,
                              onTap: () => controller.changeTab(1),
                            ),
                            _buildNavItem(
                              label: 'Profile',
                              selected: currentIndex == 2,
                              icon: Icons.person_outline_rounded,
                              avatar: buildSafeAvatar(
                                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
                                radius: 11,
                              ),
                              onTap: () => controller.changeTab(2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    bool selected = false,
    Widget? avatar,
  }) {
    return Expanded(
      child: Semantics(
        selected: selected,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  width: 56,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.accentPurple : null,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: selected ? Colors.white54 : Colors.transparent,
                    ),
                    boxShadow: selected
                        ? const [
                            BoxShadow(
                              color: Color(0x260F172A),
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            ),
                          ]
                        : const [],
                  ),
                  child:
                      avatar ??
                      Icon(
                        icon,
                        size: 22,
                        color: selected ? Colors.white : AppColors.textBlack,
                      ),
                ),
                const SizedBox(height: 3),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    color: selected
                        ? AppColors.accentPurple
                        : AppColors.textBlack,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
