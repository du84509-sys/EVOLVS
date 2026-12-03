import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

Widget buildSafeAvatar(String url, {double radius = 18}) {
  return CircleAvatar(
    radius: radius,
    backgroundColor: const Color(0xFFE5E7EB),
    child: ClipOval(
      child: Image.network(
        url,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.person,
          size: radius * 1.2,
          color: AppColors.iconGray,
        ),
      ),
    ),
  );
}
