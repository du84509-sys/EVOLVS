import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../create_post/create_post_screen.dart';
import '../profile_controller.dart';
import '../setting/setting_screen.dart';

class ProfileHeader extends GetView<ProfileController> {
  const ProfileHeader({super.key, this.onCreatePost, this.onSettings});

  final VoidCallback? onCreatePost;
  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.pureWhite,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Obx(() {
          final active = controller.activeAction.value;
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _HeaderButton(
                label: 'POST',
                icon: Icons.add_rounded,
                selected: active == ProfileAction.post,
                onTap:
                    onCreatePost ??
                    () => controller.openAction(
                      ProfileAction.post,
                      () => CreatePostScreen.open(context),
                    ),
              ),
              _HeaderButton(
                label: 'Settings',
                icon: active == ProfileAction.settings
                    ? Icons.settings_rounded
                    : Icons.settings_outlined,
                selected: active == ProfileAction.settings,
                onTap:
                    onSettings ??
                    () => controller.openAction(
                      ProfileAction.settings,
                      () => SettingsScreen.open(context),
                    ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: AppColors.softIceTint,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.dividerColor),
          borderRadius: BorderRadius.circular(18),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 4, 6, 6),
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
                    color: selected
                        ? AppColors.accentPurple
                        : Colors.transparent,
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
                  child: Icon(
                    icon,
                    size: 22,
                    color: selected ? Colors.white : AppColors.textBlack,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  label,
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
