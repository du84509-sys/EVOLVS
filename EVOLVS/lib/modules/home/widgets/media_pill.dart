import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class MediaPill extends StatelessWidget {
  const MediaPill({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor = isSelected ? AppColors.accentPurple : AppColors.inputBorder;
    final textColor = isSelected ? AppColors.accentPurple : AppColors.textBlack;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.pureWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: activeColor, width: isSelected ? 1.5 : 1.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontSize: 12, color: textColor, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
