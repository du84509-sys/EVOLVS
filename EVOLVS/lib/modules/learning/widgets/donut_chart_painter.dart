import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Custom Donut Painter for exact visual segments
class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    const strokeWidth = 14.0;

    final segments = [
      {'val': 0.38, 'color': const Color(0xFF3B82F6)},
      {'val': 0.19, 'color': const Color(0xFFA855F7)},
      {'val': 0.15, 'color': const Color(0xFFF59E0B)},
      {'val': 0.04, 'color': const Color(0xFFEC4899)},
      {'val': 0.04, 'color': const Color(0xFF10B981)},
      {'val': 0.20, 'color': const Color(0xFF60A5FA)},
    ];

    double startAngle = -math.pi / 2;

    for (final seg in segments) {
      final sweepAngle = (seg['val'] as double) * 2 * math.pi;
      final paint = Paint()
        ..color = seg['color'] as Color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
