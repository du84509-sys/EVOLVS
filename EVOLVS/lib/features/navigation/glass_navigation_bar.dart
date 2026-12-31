import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../core/app_shared.dart';
import '../profile/profile_controller.dart';

class GlassNavigationBar extends StatelessWidget {
  const GlassNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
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
                              onTap: () => onSelect(0),
                            ),
                            _buildNavItem(
                              label: 'Chat',
                              selected: currentIndex == 3,
                              icon: Icons.chat_bubble_outline_rounded,
                              onTap: () => onSelect(3),
                            ),
                            _buildNavItem(
                              label: 'Discover',
                              selected: currentIndex == 1,
                              icon: currentIndex == 1
                                  ? Icons.explore
                                  : Icons.explore_outlined,
                              onTap: () => onSelect(1),
                            ),
                            _buildNavItem(
                              label: 'Profile',
                              selected: currentIndex == 2,
                              icon: Icons.person_outline_rounded,
                              avatar: Obx(
                                () => CircleAvatar(
                                  radius: 11,
                                  foregroundImage:
                                      Get.find<ProfileController>().data.photo,
                                  backgroundColor: AppColors.purpleChipBg,
                                  child: const Icon(
                                    Icons.person_outline,
                                    size: 15,
                                    color: AppColors.accentPurple,
                                  ),
                                ),
                              ),
                              onTap: () => onSelect(2),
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
