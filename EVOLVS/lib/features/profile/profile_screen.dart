import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_shared.dart';

class ProfileScreen extends StatefulWidget {
const ProfileScreen({super.key});

@override
State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
late TabController _tabController;

@override
void initState() {
super.initState();
_tabController = TabController(length: 3, vsync: this);
}

@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(
'My Profile',
style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textBlack),
),
OutlinedButton.icon(
onPressed: () {},
icon: const Icon(Icons.bar_chart_rounded, size: 16, color: AppColors.accentPurple),
label: Text(
'Overview',
style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
),
style: OutlinedButton.styleFrom(
side: const BorderSide(color: AppColors.accentPurple, width: 1.2),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
minimumSize: const Size(60, 32),
),
),
],
),
const SizedBox(height: 12),
_buildUserProfileCard(),
const SizedBox(height: 14),
_buildSkillsCard(),
const SizedBox(height: 14),
_buildProfileTabsCard(),
],
);
}

Widget _buildUserProfileCard() {
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.pureWhite,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.cardBorder),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
buildSafeAvatar('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200', radius: 36),
const Spacer(),
_buildSquareButton(Icons.share_outlined),
const SizedBox(width: 8),
_buildSquareButton(Icons.settings_outlined),
const SizedBox(width: 8),
OutlinedButton.icon(
onPressed: () {},
icon: const Icon(Icons.edit_outlined, size: 14, color: AppColors.accentPurple),
label: Text(
'Edit Profile',
style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
),
style: OutlinedButton.styleFrom(
side: const BorderSide(color: AppColors.accentPurple, width: 1.2),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
minimumSize: const Size(60, 36),
),
),
],
),
const SizedBox(height: 12),
Text(
'Dhruv Upadhyay',
style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textBlack),
),
const SizedBox(height: 2),
Text(
'@dhruvupadhyay',
style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted),
),
const SizedBox(height: 10),
Row(
children: [
Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
decoration: BoxDecoration(
color: AppColors.purpleChipBg,
borderRadius: BorderRadius.circular(12),
),
child: Row(
children: [
const Icon(Icons.shopping_bag_outlined, size: 14, color: AppColors.accentPurple),
const SizedBox(width: 4),
Text(
'Student',
style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
),
],
),
),
const SizedBox(width: 10),
Row(
children: [
const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textMuted),
const SizedBox(width: 2),
Text(
'India',
style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
),
],
),
],
),
const SizedBox(height: 18),
Row(
children: [
_buildStatCol('0', 'POSTS'),
const SizedBox(width: 28),
_buildStatCol('0', 'CONNECTIONS'),
const SizedBox(width: 28),
_buildStatCol('9', 'SKILLS'),
],
),
],
),
);
}

Widget _buildStatCol(String count, String label) {
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
count,
style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textBlack),
),
Text(
label,
style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.8),
),
],
);
}

Widget _buildSquareButton(IconData icon) {
return Container(
width: 36,
height: 36,
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(10),
border: Border.all(color: AppColors.inputBorder),
),
child: Icon(icon, size: 18, color: AppColors.iconGray),
);
}

Widget _buildSkillsCard() {
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.pureWhite,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.cardBorder),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(
'Skills & Curiosities',
style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textBlack),
),
Text(
'Edit',
style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
),
],
),
const SizedBox(height: 14),
Row(
children: [
const Icon(Icons.check_circle_outline_rounded, size: 14, color: AppColors.textMuted),
const SizedBox(width: 6),
Text(
'SKILLS I CAN DO',
style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.7),
),
],
),
const SizedBox(height: 8),
Wrap(
spacing: 8,
runSpacing: 8,
children: ['Python', 'AI/ML', 'UI/UX', 'Photography']
    .map((skill) => _buildCustomChip(
label: skill,
bgColor: AppColors.purpleChipBg,
textColor: AppColors.purpleChipText,
borderColor: AppColors.purpleChipBorder,
))
    .toList(),
),
const SizedBox(height: 16),
Row(
children: [
const Icon(Icons.adjust_rounded, size: 14, color: AppColors.textMuted),
const SizedBox(width: 6),
Text(
'AREAS OF CURIOSITY',
style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.7),
),
],
),
const SizedBox(height: 8),
Wrap(
spacing: 8,
runSpacing: 8,
children: [
'Python', 'Cybersecurity', 'AI/ML', 'UI/UX',
'3D', 'Animation', 'Photography', 'Storytelling', 'Entrepreneurship'
]
    .map((skill) => _buildCustomChip(
label: skill,
bgColor: AppColors.amberChipBg,
textColor: AppColors.amberChipText,
borderColor: AppColors.amberChipBorder,
))
    .toList(),
),
],
),
);
}

Widget _buildCustomChip({
required String label,
required Color bgColor,
required Color textColor,
required Color borderColor,
}) {
return Container(
padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
decoration: BoxDecoration(
color: bgColor,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: borderColor),
),
child: Text(
label,
style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: textColor),
),
);
}

Widget _buildProfileTabsCard() {
return Container(
decoration: BoxDecoration(
color: AppColors.pureWhite,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.cardBorder),
),
child: Column(
children: [
TabBar(
controller: _tabController,
labelColor: AppColors.accentPurple,
unselectedLabelColor: AppColors.textMuted,
indicatorColor: AppColors.accentPurple,
indicatorWeight: 2.5,
labelStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700),
tabs: const [
Tab(icon: Icon(Icons.grid_view_rounded, size: 16), text: 'All Posts'),
Tab(icon: Icon(Icons.photo_outlined, size: 16), text: 'Images'),
Tab(icon: Icon(Icons.videocam_outlined, size: 16), text: 'Short Video'),
],
),
Container(
padding: const EdgeInsets.symmetric(vertical: 40),
alignment: Alignment.center,
child: Column(
children: [
Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade300),
const SizedBox(height: 8),
Text(
'No posts yet',
style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted),
),
],
),
),
],
),
);
}
}

/// ==============================================================
/// 13. SIDE NAVIGATION DRAWER (OPENED VIA 3-LINE HAMBURGER)
/// ==============================================================
