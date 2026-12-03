import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/user_profile_card.dart';
import '../widgets/skills_card.dart';
import '../widgets/profile_tabs_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My Profile',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textBlack),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.bar_chart_rounded, size: 16, color: AppColors.accentPurple),
              label: const Text(
                'Overview',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.accentPurple, width: 1.2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                minimumSize: const Size(60, 32),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const UserProfileCard(),
        const SizedBox(height: 14),
        const SkillsCard(),
        const SizedBox(height: 14),
        ProfileTabsCard(tabController: _tabController),
      ],
    );
  }
}
