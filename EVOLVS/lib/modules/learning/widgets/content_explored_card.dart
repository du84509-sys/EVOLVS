import 'package:flutter/material.dart';
import 'section_card.dart';

class ContentExploredCard extends StatelessWidget {
  const ContentExploredCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Content explored (this month)',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          ),
          const SizedBox(height: 16),
          _buildProgressRow(Icons.videocam_outlined, 'Short videos', 0, 0.0),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.text_fields_outlined, 'Text posts', 0, 0.0),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.image_outlined, 'Images', 18, 1.0, barColor: const Color(0xFFF43F5E)),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.description_outlined, 'Documents', 0, 0.0),
        ],
      ),
    );
  }

  Widget _buildProgressRow(IconData icon, String title, int count, double progress, {Color barColor = const Color(0xFFE5E7EB)}) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF4B5563)),
        const SizedBox(width: 8),
        SizedBox(
          width: 105,
          child: Text(
            '$title\n($count)',
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF1F2937), height: 1.2),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 38,
          child: Text(
            '${(progress * 100).toInt()}%',
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF6B7280)),
          ),
        ),
      ],
    );
  }
}
