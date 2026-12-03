import 'package:flutter/material.dart';
import 'section_card.dart';

class CuriosityTopicsCard extends StatelessWidget {
  const CuriosityTopicsCard({
    super.key,
    required this.showAll,
    required this.onToggle,
  });

  final bool showAll;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final topics = [
      'Python', 'Cybersecurity', 'AI/ML', 'UI/UX',
      '3D', 'Animation', 'Photography', 'Storytelling', 'Entrepreneurship'
    ];

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Curiosity & Learning Topic',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
              ),
              GestureDetector(
                onTap: () {
                  onToggle();
                },
                child: Text(
                  showAll ? 'Show less' : 'Show all',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFFA855F7)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: (showAll ? topics : topics.take(4)).map((t) => _buildTopicChip(t)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFCE8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFEF08A)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lightbulb_outline_rounded, size: 16, color: Color(0xFFCA8A04)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1F2937)),
          ),
        ],
      ),
    );
  }
}
