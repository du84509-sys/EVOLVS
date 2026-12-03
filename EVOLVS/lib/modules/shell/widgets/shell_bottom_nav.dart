import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/current_user.dart';
import '../../../core/widgets/safe_avatar.dart';

class ShellBottomNav extends StatelessWidget {
  const ShellBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.pureWhite,
        border: Border(top: BorderSide(color: AppColors.cardBorder, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () => onSelect(0),
                icon: Icon(
                  currentIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
                  color: currentIndex == 0 ? AppColors.accentPurple : AppColors.textBlack,
                  size: 26,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search_rounded, color: AppColors.textBlack, size: 26),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.textBlack, size: 24),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textBlack, size: 26),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.grid_view_rounded, color: AppColors.textBlack, size: 24),
              ),
              GestureDetector(
                onTap: () => onSelect(1),
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: currentIndex == 1 ? AppColors.accentPurple : Colors.transparent,
                      width: 2.2,
                    ),
                  ),
                  child: buildSafeAvatar(CurrentUser.avatarUrl, radius: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
