import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../profile/screens/profile_screen.dart';
import '../widgets/learning_top_bar.dart';
import '../widgets/motivation_banner.dart';
import '../widgets/stats_grid.dart';
import '../widgets/posts_explored_card.dart';
import '../widgets/content_explored_card.dart';
import '../widgets/skill_interest_card.dart';
import '../widgets/skills_exploring_card.dart';
import '../widgets/curiosity_topics_card.dart';
import '../widgets/learning_bottom_nav.dart';

class MyLearningScreen extends StatefulWidget {
  const MyLearningScreen({super.key});

  @override
  State<MyLearningScreen> createState() => _MyLearningScreenState();
}

class _MyLearningScreenState extends State<MyLearningScreen> {
  int _currentNavIndex = 2; // 0: Home, 1: Discover, 2: My Learning, 3: Profile
  int _selectedPeriodIndex = 0; // 0: This month, 1: All time
  bool _showAllTopics = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFC),
      body: SafeArea(
        child: _buildCurrentBody(),
      ),
      bottomNavigationBar: LearningBottomNav(
        currentIndex: _currentNavIndex,
        onSelect: (index) => setState(() => _currentNavIndex = index),
      ),
    );
  }

  Widget _buildCurrentBody() {
    if (_currentNavIndex == 3) {
      return const ProfileScreen();
    } else if (_currentNavIndex == 1) {
      return const Center(
        child: Text(
          'Discover',
          style: TextStyle(fontSize: 18, color: AppColors.textMuted),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LearningTopBar(onProfileTap: () => setState(() => _currentNavIndex = 3)),
          const SizedBox(height: 20),
          const Text(
            'My Learning',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E1435),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'A reflection of your curiosity, growth and learning journey.',
            style: TextStyle(fontSize: 14, color: Color(0xFF7E7A92)),
          ),
          const SizedBox(height: 6),
          const Text(
            '“A little progress each day adds up to big changes.”',
            style: TextStyle(
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: Color(0xFF4A4458),
            ),
          ),
          const SizedBox(height: 18),
          const MotivationBanner(),
          const SizedBox(height: 16),
          const StatsGrid(),
          const SizedBox(height: 16),
          PostsExploredCard(
            selectedPeriodIndex: _selectedPeriodIndex,
            onPeriodChanged: (index) => setState(() => _selectedPeriodIndex = index),
          ),
          const SizedBox(height: 16),
          const ContentExploredCard(),
          const SizedBox(height: 16),
          const SkillInterestCard(),
          const SizedBox(height: 16),
          const SkillsExploringCard(),
          const SizedBox(height: 16),
          CuriosityTopicsCard(
            showAll: _showAllTopics,
            onToggle: () => setState(() => _showAllTopics = !_showAllTopics),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
