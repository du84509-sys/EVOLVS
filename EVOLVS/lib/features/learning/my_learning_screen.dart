import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_shared.dart';
import '../discover/discover_binding.dart';
import '../discover/discover_screen.dart';
import '../profile/profile_screen.dart';
import 'my_learning_controller.dart';

class MyLearningScreen extends GetView<MyLearningController> {
  const MyLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: const Color(0xFFF9FAFC),
        body: SafeArea(child: _buildCurrentBody()),
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  Widget _buildCurrentBody() {
    return switch (controller.currentNavIndex.value) {
      1 => const DiscoverScreen(tag: DiscoverBinding.learningTag),
      3 => const ProfileScreen(),
      _ => _buildLearningDashboard(),
    };
  }

  Widget _buildLearningDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopBar(),
          const SizedBox(height: 20),
          Text(
            'My Learning',
            style: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1E1435),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'A reflection of your curiosity, growth and learning journey.',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF7E7A92),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '“A little progress each day adds up to big changes.”',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: const Color(0xFF4A4458),
            ),
          ),
          const SizedBox(height: 18),
          _buildMotivationBanner(),
          const SizedBox(height: 16),
          _buildStatsGrid(),
          const SizedBox(height: 16),
          _buildPostsExploredCard(),
          const SizedBox(height: 16),
          _buildContentExploredCard(),
          const SizedBox(height: 16),
          _buildSkillInterestCard(),
          const SizedBox(height: 16),
          _buildSkillsExploringCard(),
          const SizedBox(height: 16),
          _buildCuriosityTopicsCard(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Color(0xFF6B7280), size: 20),
                const SizedBox(width: 8),
                Text(
                  'Search people...',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF9CA3AF),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(23),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: const Icon(
            Icons.notifications_none_outlined,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => controller.selectNav(3),
          child: buildSafeAvatar(
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
            radius: 23,
          ),
        ),
      ],
    );
  }

  Widget _buildMotivationBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFA855F7),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Keep evolving, Dhruv',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "You've picked 4 skills and 9 topics to explore, shared 0 posts and explored 18 posts. Small, meaningful steps toward a better you.",
            style: GoogleFonts.inter(
              fontSize: 13.5,
              height: 1.4,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              _buildStatCard(
                icon: Icons.menu_book_rounded,
                iconColor: const Color(0xFF3B82F6),
                iconBg: const Color(0xFFEFF6FF),
                value: '40',
                title: 'Total explored posts',
                subtitle: '18 unique · 22 repeated',
                subtitleColor: const Color(0xFFD97706),
              ),
              const SizedBox(height: 12),
              _buildStatCard(
                icon: Icons.local_fire_department_rounded,
                iconColor: const Color(0xFFD97706),
                iconBg: const Color(0xFFFEF3C7),
                value: '0',
                title: 'Day streak',
                subtitle: 'No streak yet',
                subtitleColor: const Color(0xFFD97706),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              _buildStatCard(
                icon: Icons.layers_outlined,
                iconColor: const Color(0xFF10B981),
                iconBg: const Color(0xFFD1FAE5),
                value: '0',
                title: 'Total Learned',
              ),
              const SizedBox(height: 12),
              _buildStatCard(
                icon: Icons.thumb_up_alt_outlined,
                iconColor: const Color(0xFFEC4899),
                iconBg: const Color(0xFFFCE7F3),
                value: '0',
                title: 'Helpful reactions',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String value,
    required String title,
    String? subtitle,
    Color? subtitleColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF6B7280),
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: GoogleFonts.inter(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: subtitleColor ?? const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPostsExploredCard() {
    final selectedPeriod = controller.selectedPeriodIndex.value;
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Posts explored',
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildToggleButton('This month', selectedPeriod == 0, () {
                  controller.selectPeriod(0);
                }),
                _buildToggleButton('All time', selectedPeriod == 1, () {
                  controller.selectPeriod(1);
                }),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.remove_red_eye_outlined,
                  color: Color(0xFF4F46E5),
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '18',
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  Text(
                    'unique posts this month',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'No data last month',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: const Color(0xFF9333EA),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'All-time: 18',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFA855F7) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFF374151),
          ),
        ),
      ),
    );
  }

  Widget _buildContentExploredCard() {
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Content explored (this month)',
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 16),
          _buildProgressRow(Icons.videocam_outlined, 'Short videos', 0, 0.0),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.text_fields_outlined, 'Text posts', 0, 0.0),
          const SizedBox(height: 14),
          _buildProgressRow(
            Icons.image_outlined,
            'Images',
            18,
            1.0,
            barColor: const Color(0xFFF43F5E),
          ),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.description_outlined, 'Documents', 0, 0.0),
        ],
      ),
    );
  }

  Widget _buildProgressRow(
    IconData icon,
    String title,
    int count,
    double progress, {
    Color barColor = const Color(0xFFE5E7EB),
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF4B5563)),
        const SizedBox(width: 8),
        SizedBox(
          width: 105,
          child: Text(
            '$title\n($count)',
            style: GoogleFonts.inter(
              fontSize: 12.5,
              color: const Color(0xFF1F2937),
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 38,
          child: Text(
            '${(progress * 100).toInt()}%',
            textAlign: TextAlign.end,
            style: GoogleFonts.inter(
              fontSize: 12.5,
              color: const Color(0xFF6B7280),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillInterestCard() {
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Skill interest (this month)',
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(110, 110),
                      painter: DonutChartPainter(),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '38%',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Python',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [
                    _buildLegendItem(const Color(0xFF3B82F6), 'Python', '38%'),
                    _buildLegendItem(
                      const Color(0xFFA855F7),
                      'Cybersecurity',
                      '19%',
                    ),
                    _buildLegendItem(
                      const Color(0xFFF59E0B),
                      'JavaScript',
                      '15%',
                    ),
                    _buildLegendItem(const Color(0xFFEC4899), 'AI/ML', '4%'),
                    _buildLegendItem(const Color(0xFF10B981), 'Cloud', '4%'),
                    _buildLegendItem(const Color(0xFF60A5FA), 'Other', '19%'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color dotColor, String title, String percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        children: [
          CircleAvatar(radius: 4.5, backgroundColor: dotColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: const Color(0xFF374151),
              ),
            ),
          ),
          Text(
            percentage,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsExploringCard() {
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Skills you're exploring",
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: controller.skills.map(_buildSkillChip).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE9D5FF)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.auto_awesome_outlined,
            size: 16,
            color: Color(0xFFA855F7),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCuriosityTopicsCard() {
    final showAll = controller.showAllTopics.value;
    final topics = showAll ? controller.topics : controller.topics.take(4);

    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Curiosity & Learning Topic',
                style: GoogleFonts.inter(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF111827),
                ),
              ),
              GestureDetector(
                onTap: () {
                  controller.toggleTopics();
                },
                child: Text(
                  showAll ? 'Show less' : 'Show all',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFA855F7),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: topics.map(_buildTopicChip).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFCE8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFEF08A)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.lightbulb_outline_rounded,
            size: 16,
            color: Color(0xFFCA8A04),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContainerWrapper({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: child,
    );
  }

  // Bottom navigation

  Widget _buildBottomNav() {
    final currentIndex = controller.currentNavIndex.value;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              currentIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
              'Home',
              currentIndex == 0,
              onTap: () => Get.back(),
            ),
            _buildNavItem(
              currentIndex == 1 ? Icons.explore : Icons.explore_outlined,
              'Discover',
              currentIndex == 1,
              onTap: () => controller.selectNav(1),
            ),
            _buildNavItem(
              currentIndex == 2
                  ? Icons.menu_book_rounded
                  : Icons.menu_book_outlined,
              'My Learning',
              currentIndex == 2,
              onTap: () => controller.selectNav(2),
            ),
            _buildNavItem(
              currentIndex == 3 ? Icons.person_rounded : Icons.person_outline,
              'Profile',
              currentIndex == 3,
              onTap: () => controller.selectNav(3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    bool isSelected, {
    VoidCallback? onTap,
  }) {
    final color = isSelected
        ? const Color(0xFFA855F7)
        : const Color(0xFF9CA3AF);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              color: color,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

/// Draws the skill interest chart.

class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    const strokeWidth = 14.0;

    final segments = [
      {'val': 0.38, 'color': const Color(0xFF3B82F6)},
      {'val': 0.19, 'color': const Color(0xFFA855F7)},
      {'val': 0.15, 'color': const Color(0xFFF59E0B)},
      {'val': 0.04, 'color': const Color(0xFFEC4899)},
      {'val': 0.04, 'color': const Color(0xFF10B981)},
      {'val': 0.20, 'color': const Color(0xFF60A5FA)},
    ];

    double startAngle = -math.pi / 2;

    for (final seg in segments) {
      final sweepAngle = (seg['val'] as double) * 2 * math.pi;
      final paint = Paint()
        ..color = seg['color'] as Color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
