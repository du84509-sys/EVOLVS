import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import 'notification_controller.dart';

class NotificationsScreen extends GetView<NotificationsController> {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pureWhite,
        foregroundColor: AppColors.textBlack,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        title: const Text('Notifications'),
      ),
      body: SafeArea(
        child: Obx(() {
          final selectedTab = controller.selectedTab;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final tab in NotificationTab.values)
                      ChoiceChip(
                        label: Text(tab.label),
                        selected: tab == selectedTab,
                        showCheckmark: false,
                        selectedColor: AppColors.accentPurple,
                        backgroundColor: AppColors.pureWhite,
                        labelStyle: TextStyle(
                          color: tab == selectedTab
                              ? AppColors.pureWhite
                              : AppColors.textBlack,
                        ),
                        onSelected: (_) => controller.selectTab(tab),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _NotificationEmptyState(
                    message: selectedTab.emptyMessage,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _NotificationEmptyState extends StatelessWidget {
  const _NotificationEmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.dividerColor),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 34,
              backgroundColor: AppColors.purpleChipBg,
              child: Icon(
                Icons.notifications_none_rounded,
                color: AppColors.accentPurple,
                size: 30,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}