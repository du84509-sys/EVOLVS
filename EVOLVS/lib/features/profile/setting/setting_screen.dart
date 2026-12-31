import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import '../widgets/profile_dialog.dart';
import 'help_support/help_support_controller.dart';
import 'settings_binding.dart';
import 'settings_controller.dart';
import 'help_support/help_support_screen.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  static Future<void> open(BuildContext context) async {
    if (Get.isRegistered<SettingsController>()) return;
    SettingsBinding().dependencies();
    try {
      await showProfileDialog(context, const SettingsScreen());
    } finally {
      Get.delete<HelpSupportController>();
      Get.delete<SettingsController>();
    }
  }

  static const Color _dangerColor = Color(0xFFFF365E);
  static const Color _dangerBackground = Color(0xFFFFEDF1);
  static const Color _purpleBackground = Color(0xFFF4EAFF);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context),

            const Divider(height: 1, color: AppColors.dividerColor),

            Flexible(
              child: Obx(
                () => controller.isHelpOpen.value
                    ? HelpSupportScreen(onBack: controller.closeHelp)
                    : ListView(
                        shrinkWrap: true,
                        primary: false,
                        padding: const EdgeInsets.all(10),
                        children: [
                          _buildSettingsItem(
                            icon: Icons.info_outline_rounded,
                            title: 'About Us',
                            onTap: controller.openAboutUs,
                          ),

                          const SizedBox(height: 8),

                          _buildSettingsItem(
                            icon: Icons.help_outline_rounded,
                            title: 'Help',
                            onTap: controller.openHelp,
                          ),

                          const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Divider(
                              height: 1,
                              color: AppColors.dividerColor,
                            ),
                          ),

                          _buildSettingsItem(
                            icon: Icons.logout_rounded,
                            title: 'Log Out',
                            isDestructive: true,
                            onTap: controller.logout,
                          ),

                          const SizedBox(height: 8),

                          _buildSettingsItem(
                            icon: Icons.delete_outline_rounded,
                            title: 'Delete Account',
                            isDestructive: true,
                            onTap: controller.deleteAccount,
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 8, 12, 8),
      child: Row(
        children: [
          Text(
            'Settings',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textBlack,
            ),
          ),

          const Spacer(),

          IconButton(
            tooltip: 'Close',
            onPressed: () => Navigator.pop(context),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.inputBorder),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(
              Icons.close_rounded,
              size: 20,
              color: AppColors.iconGray,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        hoverColor: isDestructive ? _dangerBackground : _purpleBackground,
        splashColor: isDestructive ? _dangerBackground : _purpleBackground,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          child: Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: isDestructive ? _dangerBackground : _purpleBackground,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color: isDestructive ? _dangerColor : AppColors.accentPurple,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDestructive ? _dangerColor : AppColors.textBlack,
                  ),
                ),
              ),

              if (!isDestructive)
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: Color(0xFFC4B5D6),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
