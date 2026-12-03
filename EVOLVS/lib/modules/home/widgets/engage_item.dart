import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class EngageItem extends StatelessWidget {
  const EngageItem({
    super.key,
    required this.icon,
    required this.count,
  });

  final IconData icon;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textBlack),
        const SizedBox(width: 4),
        Text(count, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
      ],
    );
  }
}
