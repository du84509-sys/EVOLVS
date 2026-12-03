import 'package:flutter/material.dart';

class MotivationBanner extends StatelessWidget {
  const MotivationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFA855F7),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Keep evolving, Dhruv',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(
            "You've picked 4 skills and 9 topics to explore, shared 0 posts and explored 18 posts. Small, meaningful steps toward a better you.",
            style: TextStyle(fontSize: 13.5, height: 1.4, color: Colors.white.withValues(alpha: 0.9)),
          ),
        ],
      ),
    );
  }
}
