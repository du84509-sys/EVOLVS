import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'skill_chip.dart';

class SkillsCard extends StatelessWidget {
  const SkillsCard({super.key});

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
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Skills & Curiosities',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textBlack),
              ),
              Text(
                'Edit',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.check_circle_outline_rounded, size: 14, color: AppColors.textMuted),
              SizedBox(width: 6),
              Text(
                'SKILLS I CAN DO',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.7),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Python', 'AI/ML', 'UI/UX', 'Photography']
                .map((skill) => ProfileChip(
              label: skill,
              bgColor: AppColors.purpleChipBg,
              textColor: AppColors.purpleChipText,
              borderColor: AppColors.purpleChipBorder,
            ))
                .toList(),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Icon(Icons.adjust_rounded, size: 14, color: AppColors.textMuted),
              SizedBox(width: 6),
              Text(
                'AREAS OF CURIOSITY',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.7),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              'Python', 'Cybersecurity', 'AI/ML', 'UI/UX',
              '3D', 'Animation', 'Photography', 'Storytelling', 'Entrepreneurship'
            ]
                .map((skill) => ProfileChip(
              label: skill,
              bgColor: AppColors.amberChipBg,
              textColor: AppColors.amberChipText,
              borderColor: AppColors.amberChipBorder,
            ))
                .toList(),
          ),
        ],
      ),
    );
  }
}
