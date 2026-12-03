import 'package:flutter/material.dart';

class LearningBottomNav extends StatelessWidget {
  const LearningBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              currentIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
              'Home',
              currentIndex == 0,
              onTap: () => Navigator.pop(context),
            ),
            _buildNavItem(
              currentIndex == 1 ? Icons.explore : Icons.explore_outlined,
              'Discover',
              currentIndex == 1,
              onTap: () => onSelect(1),
            ),
            _buildNavItem(
              currentIndex == 2 ? Icons.menu_book_rounded : Icons.menu_book_outlined,
              'My Learning',
              currentIndex == 2,
              onTap: () => onSelect(2),
            ),
            _buildNavItem(
              currentIndex == 3 ? Icons.person_rounded : Icons.person_outline,
              'Profile',
              currentIndex == 3,
              onTap: () => onSelect(3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected, {VoidCallback? onTap}) {
    final color = isSelected ? const Color(0xFFA855F7) : const Color(0xFF9CA3AF);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
