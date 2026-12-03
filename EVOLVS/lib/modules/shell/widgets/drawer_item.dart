import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (isActive) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            colors: [AppColors.primaryNeonViolet, AppColors.primaryVioletDark],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryNeonViolet.withValues(alpha: 0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          dense: true,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: Icon(icon, color: AppColors.pureWhite),
          title: Text(
            label,
            style: const TextStyle(color: AppColors.pureWhite, fontWeight: FontWeight.w700, fontSize: 14),
          ),
          onTap: onTap,
        ),
      );
    }

    return ListTile(
      dense: true,
      leading: Icon(icon, color: AppColors.textBlack),
      title: Text(
        label,
        style: const TextStyle(color: AppColors.textBlack, fontWeight: FontWeight.w600, fontSize: 14),
      ),
      onTap: onTap,
    );
  }
}
