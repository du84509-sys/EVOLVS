import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/safe_avatar.dart';
import 'square_button.dart';
import 'stat_column.dart';

class UserProfileCard extends StatelessWidget {
  const UserProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildSafeAvatar('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200', radius: 36),
              const Spacer(),
              SquareButton(icon: Icons.share_outlined),
              const SizedBox(width: 8),
              SquareButton(icon: Icons.settings_outlined),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit_outlined, size: 14, color: AppColors.accentPurple),
                label: const Text(
                  'Edit Profile',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.accentPurple, width: 1.2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  minimumSize: const Size(60, 36),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Dhruv Upadhyay',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textBlack),
          ),
          const SizedBox(height: 2),
          const Text(
            '@dhruvupadhyay',
            style: TextStyle(fontSize: 13, color: AppColors.textMuted),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.purpleChipBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.shopping_bag_outlined, size: 14, color: AppColors.accentPurple),
                    SizedBox(width: 4),
                    Text(
                      'Student',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 14, color: AppColors.textMuted),
                  SizedBox(width: 2),
                  Text(
                    'India',
                    style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              StatColumn(count: '0', label: 'POSTS'),
              const SizedBox(width: 28),
              StatColumn(count: '0', label: 'CONNECTIONS'),
              const SizedBox(width: 28),
              StatColumn(count: '9', label: 'SKILLS'),
            ],
          ),
        ],
      ),
    );
  }
}
