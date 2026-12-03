import 'package:flutter/material.dart';
import 'stat_card.dart';

class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              StatCard(
                icon: Icons.menu_book_rounded,
                iconColor: const Color(0xFF3B82F6),
                iconBg: const Color(0xFFEFF6FF),
                value: '40',
                title: 'Total explored posts',
                subtitle: '18 unique · 22 repeated',
                subtitleColor: const Color(0xFFD97706),
              ),
              const SizedBox(height: 12),
              StatCard(
                icon: Icons.local_fire_department_rounded,
                iconColor: const Color(0xFFD97706),
                iconBg: const Color(0xFFFEF3C7),
                value: '0',
                title: 'Day streak',
                subtitle: 'No streak yet',
                subtitleColor: const Color(0xFFD97706),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              StatCard(
                icon: Icons.layers_outlined,
                iconColor: const Color(0xFF10B981),
                iconBg: const Color(0xFFD1FAE5),
                value: '0',
                title: 'Total Learned',
              ),
              const SizedBox(height: 12),
              StatCard(
                icon: Icons.thumb_up_alt_outlined,
                iconColor: const Color(0xFFEC4899),
                iconBg: const Color(0xFFFCE7F3),
                value: '0',
                title: 'Helpful reactions',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
