import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/current_user.dart';
import '../../../core/widgets/safe_avatar.dart';
import '../../../core/widgets/evolvs_logo.dart';
import 'drawer_item.dart';
import '../../learning/screens/my_learning_screen.dart';

class EvolvsDrawer extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;

  const EvolvsDrawer({
    super.key,
    required this.currentIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.pureWhite,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const EvolvsLogo(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.close_rounded, size: 18, color: AppColors.textBlack),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              DrawerItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isActive: currentIndex == 0,
                onTap: () => onNavigate(0),
              ),
              const SizedBox(height: 8),

              DrawerItem(
                icon: Icons.explore_outlined,
                label: 'Discover',
                isActive: false,
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 8),

              DrawerItem(
                icon: Icons.menu_book_rounded,
                label: 'My Learning',
                isActive: false,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyLearningScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              Text(
                'COMMUNITY',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey.shade400,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 12),

              DrawerItem(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Messages',
                isActive: false,
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 20),

              Text(
                'MY LEARNING GOALS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey.shade400,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),

              const Divider(color: AppColors.dividerColor),
              const SizedBox(height: 12),

              InkWell(
                onTap: () => onNavigate(1),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.appBackground,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      buildSafeAvatar(CurrentUser.avatarUrl, radius: 18),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dhruv Upadhyay',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textBlack),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '@dhruvupadhyay',
                              style: TextStyle(color: AppColors.textMuted, fontSize: 11),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.pureWhite,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.inputBorder),
                        ),
                        child: const Icon(Icons.logout_rounded, size: 16, color: AppColors.iconGray),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
