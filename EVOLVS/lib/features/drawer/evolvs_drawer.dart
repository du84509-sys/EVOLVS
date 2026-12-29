import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_shared.dart';
import '../../app/routes/app_routes.dart';
import '../auth/auth_api_service.dart';

class EvolvsDrawer extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;

  const EvolvsDrawer({
    super.key,
    required this.currentIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.pureWhite,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const EvolvsLogo(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.textBlack,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              _buildDrawerItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isActive: currentIndex == 0,
                onTap: () => onNavigate(0),
              ),
              const SizedBox(height: 8),

              _buildDrawerItem(
                icon: Icons.explore_outlined,
                label: 'Discover',
                isActive: currentIndex == 1,
                onTap: () => onNavigate(1),
              ),
              const SizedBox(height: 8),

              _buildDrawerItem(
                icon: Icons.menu_book_rounded,
                label: 'My Learning',
                isActive: false,
                onTap: () {
                  Navigator.pop(context);
                  Get.toNamed(AppRoutes.learning);
                },
              ),
              const SizedBox(height: 24),

              Text(
                'COMMUNITY',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey.shade400,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 12),

              _buildDrawerItem(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Messages',
                isActive: false,
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 20),

              Text(
                'MY LEARNING GOALS',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey.shade400,
                  letterSpacing: 1.2,
                ),
              ),

              const Spacer(),

              const Divider(color: AppColors.dividerColor),
              const SizedBox(height: 12),

              InkWell(
                onTap: () async {
                  try {
                    await AuthApiService().logout();
                  } catch (_) {}

                  if (context.mounted) {
                    Get.offAllNamed(
                      AppRoutes.auth,
                      arguments: {'isLogin': true},
                    );
                  }
                },
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.appBackground,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      buildSafeAvatar(
                        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
                        radius: 18,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dhruv Upadhyay',
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: AppColors.textBlack,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '@dhruvupadhyay',
                              style: GoogleFonts.inter(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.pureWhite,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.inputBorder,
                          ),
                        ),
                        child: const Icon(
                          Icons.logout_rounded,
                          size: 16,
                          color: AppColors.iconGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    if (isActive) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            colors: [
              AppColors.primaryNeonViolet,
              AppColors.primaryVioletDark,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryNeonViolet.withOpacity(0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          dense: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          leading: Icon(icon, color: AppColors.pureWhite),
          title: Text(
            label,
            style: GoogleFonts.inter(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
          onTap: onTap,
        ),
      );
    }

    return ListTile(
      dense: true,
      leading: Icon(icon, color: AppColors.textBlack),
      title: Text(
        label,
        style: GoogleFonts.inter(
          color: AppColors.textBlack,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      onTap: onTap,
    );
  }
}
