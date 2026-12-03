import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class EvolvsLogo extends StatelessWidget {
  const EvolvsLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            const Text(
              'evolvs',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.2,
                color: AppColors.textBlack,
              ),
            ),
            Positioned(
              bottom: 2,
              left: 0,
              child: Container(
                width: 14,
                height: 3.5,
                decoration: BoxDecoration(
                  color: AppColors.accentPurple,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Positioned(
              bottom: 1,
              right: -5,
              child: Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.logoOrangeDot,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 1),
        const Text(
          'A HUMAN GROWTH NETWORK',
          style: TextStyle(
            fontSize: 5.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.9,
            color: AppColors.textBlack,
          ),
        ),
      ],
    );
  }
}
