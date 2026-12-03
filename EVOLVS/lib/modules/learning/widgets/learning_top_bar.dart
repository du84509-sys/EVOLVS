import 'package:flutter/material.dart';
import '../../../core/widgets/safe_avatar.dart';
import '../../../core/constants/current_user.dart';

class LearningTopBar extends StatelessWidget {
  const LearningTopBar({
    super.key,
    required this.onProfileTap,
  });

  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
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
            child: const Row(
              children: [
                Icon(Icons.search, color: Color(0xFF6B7280), size: 20),
                SizedBox(width: 8),
                Text(
                  'Search people...',
                  style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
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
          child: const Icon(Icons.notifications_none_outlined, color: Color(0xFF1F2937)),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: onProfileTap,
          child: buildSafeAvatar(CurrentUser.avatarUrl, radius: 23),
        ),
      ],
    );
  }
}
