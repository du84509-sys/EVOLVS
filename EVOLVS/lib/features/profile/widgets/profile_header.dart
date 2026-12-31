import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

import '../create_post/create_post_screen.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, this.onCreatePost, this.onSettings});

  final VoidCallback? onCreatePost;
  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.pureWhite,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
        child: Row(
          children: [
            IconButton(
              tooltip: 'Create post',
              color: AppColors.accentPurple,
              onPressed: onCreatePost ?? () => CreatePostScreen.open(context),
              icon: const Icon(Icons.add_rounded),
            ),
            const Spacer(),
            IconButton(
              tooltip: 'Settings',
              color: AppColors.textBlack,
              onPressed: onSettings,
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
