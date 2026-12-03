import 'package:flutter/material.dart';
import 'section_card.dart';
import 'donut_chart_painter.dart';

class SkillInterestCard extends StatelessWidget {
  const SkillInterestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skill interest (this month)',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(110, 110),
                      painter: DonutChartPainter(),
                    ),
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('38%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('Python', style: TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [
                    _buildLegendItem(const Color(0xFF3B82F6), 'Python', '38%'),
                    _buildLegendItem(const Color(0xFFA855F7), 'Cybersecurity', '19%'),
                    _buildLegendItem(const Color(0xFFF59E0B), 'JavaScript', '15%'),
                    _buildLegendItem(const Color(0xFFEC4899), 'AI/ML', '4%'),
                    _buildLegendItem(const Color(0xFF10B981), 'Cloud', '4%'),
                    _buildLegendItem(const Color(0xFF60A5FA), 'Other', '19%'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color dotColor, String title, String percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        children: [
          CircleAvatar(radius: 4.5, backgroundColor: dotColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(title, style: const TextStyle(fontSize: 13, color: Color(0xFF374151))),
          ),
          Text(percentage, style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
        ],
      ),
    );
  }
}
