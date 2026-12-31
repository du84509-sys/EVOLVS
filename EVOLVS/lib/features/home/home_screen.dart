import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_shared.dart';
import 'home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  static const _cardDecoration = BoxDecoration(
    color: AppColors.pureWhite,
    borderRadius: BorderRadius.all(Radius.circular(16)),
    boxShadow: [
      BoxShadow(color: Color(0x120F172A), blurRadius: 20, offset: Offset(0, 6)),
      BoxShadow(color: Color(0x0A0F172A), blurRadius: 4, offset: Offset(0, 1)),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView(
        padding: EdgeInsets.fromLTRB(
          14,
          12,
          14,
          12 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          ...controller.posts.map(
            (post) => Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: _buildPostCard(post),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostCard(PostItem post) {
    return Container(
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              children: [
                buildSafeAvatar(post.avatarUrl, radius: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.authorName,
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: AppColors.textBlack,
                        ),
                      ),
                      Text(
                        post.roleDate,
                        style: GoogleFonts.inter(
                          color: AppColors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => controller.toggleConnection(post),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 0,
                    ),
                    side: const BorderSide(
                      color: AppColors.textBlack,
                      width: 1.4,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    minimumSize: const Size(60, 30),
                  ),
                  child: Text(
                    post.isConnected ? 'Connected' : '+ Connect',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textBlack,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Wrap(
              spacing: 8,
              children: post.tags
                  .map(
                    (t) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.purpleChipBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        t,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.purpleChipText,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Text(
              post.caption,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textBlack,
              ),
            ),
          ),
          const SizedBox(height: 10),
          if (post.imageUrl.isNotEmpty)
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                ClipRRect(
                  child: Image.network(
                    post.imageUrl,
                    height: 340,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 200,
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: Icon(
                          Icons.broken_image,
                          color: Colors.grey,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.75),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Tap to view full image',
                      style: GoogleFonts.inter(
                        color: AppColors.pureWhite,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => controller.toggleLike(post),
                  child: Row(
                    children: [
                      Icon(
                        post.isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 20,
                        color: post.isLiked ? Colors.red : AppColors.textBlack,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${post.likes}',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textBlack,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                _buildEngageItem(Icons.auto_awesome_outlined, '${post.sparks}'),
                const SizedBox(width: 14),
                _buildEngageItem(
                  Icons.check_circle_outline_rounded,
                  '${post.checks}',
                ),
                const SizedBox(width: 14),
                _buildEngageItem(
                  Icons.chat_bubble_outline_rounded,
                  '${post.comments}',
                ),
                const Spacer(),
                const Icon(Icons.more_horiz_rounded, color: AppColors.iconGray),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEngageItem(IconData icon, String count) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textBlack),
        const SizedBox(width: 4),
        Text(
          count,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
      ],
    );
  }
}
