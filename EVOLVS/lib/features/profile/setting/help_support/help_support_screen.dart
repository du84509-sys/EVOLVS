import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'help_support_controller.dart';

class HelpSupportScreen extends GetView<HelpSupportController> {
  const HelpSupportScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  static const Color _mutedPurple = Color(0xFF927DB5);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onBack,
              icon: const Icon(
                Icons.chevron_left_rounded,
                size: 20,
                color: _mutedPurple,
              ),
              label: Text(
                'Back',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _mutedPurple,
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          const Text(
            '🛟',
            style: TextStyle(fontSize: 36),
          ),

          const SizedBox(height: 12),

          Text(
            'Help & Support',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF100D19),
            ),
          ),

          const SizedBox(height: 14),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '${controller.helpMessage} ${controller.supportEmail}.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                height: 1.6,
                color: _mutedPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }
}