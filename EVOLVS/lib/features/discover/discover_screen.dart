import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_shared.dart';
import 'discover_controller.dart';

class DiscoverScreen extends GetView<DiscoverController> {
  const DiscoverScreen({super.key, this.tag});

  @override
  final String? tag;

  @override
  Widget build(BuildContext context) => Obx(_buildBody);

  Widget _buildBody() {
    if (controller.isLoading.value) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryNeonViolet),
      );
    }

    return RefreshIndicator(
      color: AppColors.primaryNeonViolet,
      onRefresh: controller.loadDiscoverData,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        children: [
          // Screen Title with Menu icon (matching screenshot top)
          Row(
            children: [
              Builder(
                builder: (ctx) => InkWell(
                  onTap: () {
                    try {
                      Scaffold.of(ctx).openDrawer();
                    } catch (_) {}
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: const Icon(
                      Icons.menu_rounded,
                      size: 20,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Text(
                'Discover',
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF1F1635),
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Explore what makes you curious. Learn new skills.\nBecome a better you.',
            style: GoogleFonts.inter(
              fontSize: 13.5,
              color: const Color(0xFF6B7280),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),

          // Rounded Pill Search Bar
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.search_rounded,
                  color: Color(0xFF9CA3AF),
                  size: 22,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: controller.searchController,
                    onChanged: controller.search,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColors.textBlack,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search people...',
                      hintStyle: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF9CA3AF),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (controller.searchController.text.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      controller.clearSearch();
                    },
                    child: const Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // "Your curiosities" Header with "9 topics" pill badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your curiosities',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1F1635),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '9 topics',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFA824F7),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Tap a topic to see posts about it right here.',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 14),

          // Horizontal Curiosity Cards (Vibrant Violet with Arrow)
          SizedBox(
            height: 74,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.curiosities.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final topic = controller.curiosities[index];
                return Container(
                  width: 215,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFA824F7),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFA824F7).withOpacity(0.28),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(topic.icon, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topic.title,
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${topic.postCount} posts',
                              style: GoogleFonts.inter(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 15,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 26),

          // "Skills worth exploring" Header with Info Icon
          Row(
            children: [
              Text(
                'Skills worth exploring',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1F1635),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.info_outline_rounded,
                size: 16,
                color: Color(0xFF9CA3AF),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Dual Cards: Connections & Skills
          Row(
            children: [
              Expanded(
                child: _buildSkillWorthCard(
                  icon: Icons.people_outline_rounded,
                  label: 'Connections',
                  isSelected: controller.selectedFilterTab.value == 0,
                  onTap: () => controller.selectFilterTab(0),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSkillWorthCard(
                  icon: Icons.auto_awesome_outlined,
                  label: 'Skills',
                  isSelected: controller.selectedFilterTab.value == 1,
                  onTap: () => controller.selectFilterTab(1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Tab Active Indicator Underline
          Container(
            height: 2,
            width: double.infinity,
            color: const Color(0xFFF3F4F6),
            alignment: controller.selectedFilterTab.value == 0
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              child: Container(height: 2, color: const Color(0xFFD8B4FE)),
            ),
          ),
          const SizedBox(height: 24),

          // "People you could learn from" Header
          Text(
            'People you could learn from',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1F1635),
            ),
          ),
          const SizedBox(height: 14),

          // Horizontal Learners Card List
          SizedBox(
            height: 195,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.learners.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final user = controller.learners[index];
                return _buildLearnerProfileCard(user);
              },
            ),
          ),
          const SizedBox(height: 24),

          // "Your Discovery Journey" Card (Soft Lavender Background)
          _buildDiscoveryJourneyCard(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSkillWorthCard({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFFA824F7), size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1F1635),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLearnerProfileCard(LearnerProfile user) {
    return Container(
      width: 275,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEBEBF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar + Handle + Role + Rank Badge
          Row(
            children: [
              buildSafeAvatar(user.avatarUrl, radius: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.handle,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF111827),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      user.role,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '#${user.rank}',
                  style: GoogleFonts.inter(
                    color: const Color(0xFFA824F7),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Posts & Reactions Count
          Text(
            '${user.postsCount} posts · ${user.reactionsCount} reactions',
            style: GoogleFonts.inter(
              fontSize: 12.5,
              color: const Color(0xFF4B5563),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),

          // Likes, Sparks, Checks Reactions
          Row(
            children: [
              const Icon(
                Icons.favorite_border_rounded,
                size: 16,
                color: Color(0xFFF43F5E),
              ),
              const SizedBox(width: 4),
              Text(
                '${user.likes}',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFF43F5E),
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.auto_awesome_outlined,
                size: 16,
                color: Color(0xFF6366F1),
              ),
              const SizedBox(width: 4),
              Text(
                '${user.sparks}',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF6366F1),
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.check_circle_outline_rounded,
                size: 16,
                color: Color(0xFF10B981),
              ),
              const SizedBox(width: 4),
              Text(
                '${user.checks}',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF10B981),
                ),
              ),
            ],
          ),
          const Spacer(),

          // Buttons: View Profile & Connect
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 34,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      side: const BorderSide(
                        color: Color(0xFFD8B4FE),
                        width: 1.2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: Colors.white,
                    ),
                    child: Text(
                      'View Profile',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFA824F7),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SizedBox(
                  height: 34,
                  child: ElevatedButton(
                    onPressed: () => controller.toggleConnection(user),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: user.isConnected
                          ? const Color(0xFFE5E7EB)
                          : const Color(0xFFA824F7),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      user.isConnected ? 'Connected' : 'Connect',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: user.isConnected
                            ? const Color(0xFF4B5563)
                            : Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoveryJourneyCard() {
    final steps = [
      {
        'icon': Icons.explore_outlined,
        'text': "Follow topics you're curious about",
      },
      {
        'icon': Icons.auto_awesome_outlined,
        'text': "Explore new skills and questions",
      },
      {
        'icon': Icons.people_outline_rounded,
        'text': "Connect with people who share knowledge",
      },
      {'icon': Icons.route_outlined, 'text': "Track what you want to improve"},
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF7EFFF),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Discovery Journey',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1F1635),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'The more you explore, the better we can recommend for you.',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF6B7280),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 18),

          ...steps.map((step) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14.0),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      step['icon'] as IconData,
                      color: const Color(0xFFA824F7),
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      step['text'] as String,
                      style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF1F1635),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
