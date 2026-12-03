import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class SquareButton extends StatelessWidget {
  const SquareButton({
    super.key,
    required this.icon,
  });

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Icon(icon, size: 18, color: AppColors.iconGray),
    );
  }
}
