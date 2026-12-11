import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_shared.dart';
import '../about/about_us_screen.dart';
import '../auth/auth_screen.dart';

class LandingScreen extends StatelessWidget {
const LandingScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: AppColors.landingBgPurple,
body: SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.center,
children: [
Container(
padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
decoration: BoxDecoration(
color: AppColors.pureWhite,
borderRadius: BorderRadius.circular(16),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.06),
blurRadius: 10,
offset: const Offset(0, 4),
),
],
),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Container(
decoration: BoxDecoration(
border: Border.all(color: AppColors.inputBorder),
borderRadius: BorderRadius.circular(10),
),
child: IconButton(
icon: const Icon(Icons.menu_rounded, color: AppColors.textBlack),
onPressed: () {},
),
),
const EvolvsLogo(),
Container(
decoration: BoxDecoration(
border: Border.all(color: AppColors.inputBorder),
borderRadius: BorderRadius.circular(10),
),
child: IconButton(
icon: const Icon(Icons.person_outline_rounded, color: AppColors.textBlack),
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => const AuthScreen(isLogin: true),
),
);
},
),
),
],
),
),
const SizedBox(height: 28),

Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Text('🇮🇳', style: TextStyle(fontSize: 18)),
const SizedBox(width: 8),
Text(
"India's Own Platform",
style: GoogleFonts.inter(
color: Colors.white,
fontWeight: FontWeight.w700,
fontSize: 14,
),
),
],
),
const SizedBox(height: 14),

Text(
'LESS SCROLLING.\nMORE EVOLVING.',
textAlign: TextAlign.center,
style: GoogleFonts.inter(
fontSize: 34,
fontWeight: FontWeight.w900,
letterSpacing: -0.5,
height: 1.1,
color: Colors.white,
),
),
const SizedBox(height: 22),

SizedBox(
width: double.infinity,
height: 48,
child: OutlinedButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => const AboutUsScreen(),
),
);
},
style: OutlinedButton.styleFrom(
side: const BorderSide(color: Colors.white, width: 1.5),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
backgroundColor: Colors.white.withOpacity(0.08),
),
child: Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
'See How Evolvs Works',
style: GoogleFonts.inter(
color: Colors.white,
fontSize: 14,
fontWeight: FontWeight.w700,
),
),
const SizedBox(width: 6),
const Icon(Icons.arrow_outward_rounded, color: Colors.white, size: 16),
],
),
),
),
const SizedBox(height: 12),

SizedBox(
width: double.infinity,
height: 48,
child: ElevatedButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => const AuthScreen(isLogin: false),
),
);
},
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFFC084FC).withOpacity(0.35),
elevation: 0,
side: BorderSide(color: Colors.white.withOpacity(0.8), width: 1.5),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),
child: Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
'Join Evolvs',
style: GoogleFonts.inter(
color: Colors.white,
fontSize: 14,
fontWeight: FontWeight.w700,
),
),
const SizedBox(width: 6),
const Icon(Icons.arrow_outward_rounded, color: Colors.white, size: 16),
],
),
),
),
const SizedBox(height: 28),

_buildIllustrationCard(),
const SizedBox(height: 24),

Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: AppColors.pureWhite,
borderRadius: BorderRadius.circular(20),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'YOUR FEED. YOUR INTERESTS.',
style: GoogleFonts.inter(
fontSize: 17,
fontWeight: FontWeight.w900,
color: AppColors.textBlack,
),
),
const SizedBox(height: 10),
Text(
'A social experience shaped around what you want to learn, create and explore.',
style: GoogleFonts.inter(
fontSize: 13.5,
color: AppColors.textMuted,
height: 1.4,
),
),
],
),
),
const SizedBox(height: 16),

Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: AppColors.pureWhite,
borderRadius: BorderRadius.circular(20),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'THE EVOLVS LOOP',
style: GoogleFonts.inter(
fontSize: 15,
fontWeight: FontWeight.w900,
color: AppColors.textBlack,
letterSpacing: 0.5,
),
),
const SizedBox(height: 18),
_buildLoopStep('01', 'DISCOVER', 'Find ideas and people.'),
_buildLoopStep('02', 'CREATE', 'Share what you know.'),
_buildLoopStep('03', 'CONNECT', 'Build meaningful relationships.'),
_buildLoopStep('04', 'GROW', 'Keep evolving.', isLast: true),
],
),
),
const SizedBox(height: 24),
],
),
),
),
);
}

Widget _buildIllustrationCard() {
return Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
child: Column(
children: [
Wrap(
spacing: 8,
runSpacing: 8,
alignment: WrapAlignment.center,
children: [
_buildFloatingPill(Icons.psychology_outlined, 'Psychology'),
_buildFloatingPill(Icons.fitness_center_rounded, 'Fitness & Health'),
_buildFloatingPill(Icons.menu_book_rounded, 'Philosophy'),
_buildFloatingPill(Icons.palette_outlined, 'Art & Design'),
_buildFloatingPill(Icons.camera_alt_outlined, 'Photography'),
],
),
const SizedBox(height: 20),
Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: Colors.white.withOpacity(0.8), width: 2),
),
child: Column(
children: [
const Icon(Icons.all_inclusive_rounded, color: AppColors.accentPurple, size: 28),
const SizedBox(height: 6),
Text(
'Skill Synergy',
style: GoogleFonts.inter(fontWeight: FontWeight.w800, fontSize: 13),
),
const SizedBox(height: 4),
Text(
'Grow Together',
style: GoogleFonts.inter(color: AppColors.accentPurple, fontSize: 11, fontWeight: FontWeight.w700),
),
],
),
),
const SizedBox(height: 12),
Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
_buildFloatingPill(Icons.people_alt_outlined, '+520 Connections'),
const SizedBox(width: 8),
_buildFloatingPill(Icons.favorite_rounded, '+12k'),
],
),
],
),
);
}

Widget _buildFloatingPill(IconData icon, String text) {
return Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
decoration: BoxDecoration(
color: Colors.white.withOpacity(0.92),
borderRadius: BorderRadius.circular(14),
),
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
Icon(icon, size: 12, color: AppColors.accentPurple),
const SizedBox(width: 4),
Text(
text,
style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textBlack),
),
],
),
);
}

Widget _buildLoopStep(String num, String title, String subtitle, {bool isLast = false}) {
return Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Column(
children: [
Container(
width: 8,
height: 8,
decoration: const BoxDecoration(
color: AppColors.accentPurple,
shape: BoxShape.circle,
),
),
if (!isLast)
Container(
width: 1.5,
height: 38,
color: AppColors.purpleChipBorder,
),
],
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
RichText(
text: TextSpan(
children: [
TextSpan(
text: '$num — ',
style: GoogleFonts.inter(fontWeight: FontWeight.w800, color: AppColors.accentPurple, fontSize: 12.5),
),
TextSpan(
text: title,
style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: AppColors.textBlack, fontSize: 12.5),
),
],
),
),
const SizedBox(height: 2),
Text(
subtitle,
style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 11.5),
),
if (!isLast) const SizedBox(height: 12),
],
),
),
],
);
}
}

/// ==============================================================
/// 6. DEDICATED INTERACTIVE VIDEO PLAYER COMPONENT
/// ==============================================================
