import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../widgets/profile_dialog.dart';
import 'overview_binding.dart';
import 'overview_controller.dart';

class OverviewScreen extends GetView<OverviewController> {
  const OverviewScreen({super.key});

  static Future<void> open(BuildContext context) async {
    if (Get.isRegistered<OverviewController>()) return;
    OverviewBinding().dependencies();
    try {
      await showProfileDialog(context, const OverviewScreen());
    } finally {
      Get.delete<OverviewController>();
    }
  }

  @override
  Widget build(BuildContext context) {
    final overview = controller;
    return Dialog(
      backgroundColor: AppColors.appBackground,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 10, 8),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Overview',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textBlack,
                      ),
                    ),
                  ),
                  IconButton.outlined(
                    tooltip: 'Close overview',
                    onPressed: () => Navigator.of(context).pop(),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: AppColors.inputBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    icon: const Icon(Icons.close_rounded, size: 21),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                child: Column(
                  children: [
                    _card(
                      'Daily Reaction Count',
                      'Posts and reactions received today.',
                      _counts(overview),
                    ),
                    const SizedBox(height: 14),
                    _card(
                      'Your Daily Growth',
                      'Daily counts and growth percentages for each reaction.',
                      Column(
                        children: [
                          for (final reaction in overview.reactions) ...[
                            _growth(
                              reaction.growthLabel,
                              reaction.count,
                              reaction.percent,
                            ),
                            if (reaction != overview.reactions.last)
                              const SizedBox(height: 18),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'API is not connected yet. Values shown are placeholders.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String hint, Widget content) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textBlack,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Tooltip(
                triggerMode: TooltipTriggerMode.tap,
                message: hint,
                child: const Icon(
                  Icons.info_outline_rounded,
                  size: 17,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }

  Widget _counts(OverviewController overview) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final singleColumn =
            width < MediaQuery.textScalerOf(context).scale(244);
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final (label, count) in [
              ('Posts today', overview.postsToday),
              for (final item in overview.reactions) (item.label, item.count),
            ])
              Container(
                width: singleColumn ? width : (width - 10) / 2,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9F6FF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFEDE3FC)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$count',
                      style: const TextStyle(
                        fontSize: 23,
                        height: 1.1,
                        color: AppColors.accentPurple,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      label.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        letterSpacing: 0.6,
                        color: Color(0xFF756888),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _growth(String label, int count, int percent) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF31234C),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              '$count · $percent%',
              style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
            ),
          ],
        ),
        const SizedBox(height: 7),
        LinearProgressIndicator(
          value: (percent / 100).clamp(0.0, 1.0),
          semanticsLabel: label,
          backgroundColor: AppColors.dividerColor,
          color: AppColors.accentPurple,
          borderRadius: BorderRadius.circular(6),
          minHeight: 6,
        ),
      ],
    );
  }
}
