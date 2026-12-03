import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ProfileTabsCard extends StatelessWidget {
  const ProfileTabsCard({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          TabBar(
            controller: tabController,
            labelColor: AppColors.accentPurple,
            unselectedLabelColor: AppColors.textMuted,
            indicatorColor: AppColors.accentPurple,
            indicatorWeight: 2.5,
            labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            tabs: const [
              Tab(icon: Icon(Icons.grid_view_rounded, size: 16), text: 'All Posts'),
              Tab(icon: Icon(Icons.photo_outlined, size: 16), text: 'Images'),
              Tab(icon: Icon(Icons.videocam_outlined, size: 16), text: 'Short Video'),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40),
            alignment: Alignment.center,
            child: Column(
              children: [
                Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade300),
                const SizedBox(height: 8),
                const Text(
                  'No posts yet',
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
