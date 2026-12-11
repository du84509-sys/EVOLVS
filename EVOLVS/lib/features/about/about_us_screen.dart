import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_shared.dart';
import '../auth/auth_screen.dart';

class EvolvsVideoPlayer extends StatefulWidget {
final String? videoUrl;
const EvolvsVideoPlayer({super.key, this.videoUrl});

@override
State<EvolvsVideoPlayer> createState() => _EvolvsVideoPlayerState();
}

class _EvolvsVideoPlayerState extends State<EvolvsVideoPlayer> {
bool _isPlaying = false;
bool _isMuted = false;
double _currentSeconds = 24.0;
final double _totalSeconds = 112.0;
Timer? _timer;

@override
void dispose() {
_timer?.cancel();
super.dispose();
}

void _togglePlayPause() {
setState(() {
_isPlaying = !_isPlaying;
if (_isPlaying) {
_timer = Timer.periodic(const Duration(seconds: 1), (timer) {
setState(() {
if (_currentSeconds < _totalSeconds) {
_currentSeconds += 1.0;
} else {
_isPlaying = false;
_timer?.cancel();
}
});
});
} else {
_timer?.cancel();
}
});
}

String _formatDuration(double seconds) {
int m = (seconds ~/ 60);
int s = (seconds % 60).toInt();
return '$m:${s.toString().padLeft(2, '0')}';
}

@override
Widget build(BuildContext context) {
return Container(
width: double.infinity,
height: 220,
decoration: BoxDecoration(
color: const Color(0xFF0F0C1B),
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.black, width: 1.8),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.25),
blurRadius: 10,
offset: const Offset(0, 4),
),
],
),
child: ClipRRect(
borderRadius: BorderRadius.circular(18),
child: Stack(
alignment: Alignment.center,
children: [
Positioned.fill(
child: Image.network(
'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=900&auto=format&fit=crop&q=80',
fit: BoxFit.cover,
errorBuilder: (context, error, stackTrace) => Container(
color: const Color(0xFF140D26),
),
),
),
Positioned.fill(
child: Container(
decoration: BoxDecoration(
gradient: LinearGradient(
colors: [
Colors.black.withOpacity(0.4),
Colors.black.withOpacity(0.7),
],
begin: Alignment.topCenter,
end: Alignment.bottomCenter,
),
),
),
),
GestureDetector(
onTap: _togglePlayPause,
child: Container(
width: 60,
height: 60,
decoration: BoxDecoration(
color: AppColors.accentPurple.withOpacity(0.92),
shape: BoxShape.circle,
boxShadow: [
BoxShadow(
color: AppColors.accentPurple.withOpacity(0.4),
blurRadius: 18,
spreadRadius: 3,
),
],
),
child: Icon(
_isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
color: Colors.white,
size: 34,
),
),
),
Positioned(
top: 12,
left: 14,
child: Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
decoration: BoxDecoration(
color: Colors.black.withOpacity(0.65),
borderRadius: BorderRadius.circular(12),
border: Border.all(color: Colors.white.withOpacity(0.15)),
),
child: Row(
children: [
Container(
width: 6,
height: 6,
decoration: const BoxDecoration(
color: Colors.redAccent,
shape: BoxShape.circle,
),
),
const SizedBox(width: 6),
Text(
'Our Story',
style: GoogleFonts.inter(
color: Colors.white,
fontSize: 11,
fontWeight: FontWeight.w600,
),
),
],
),
),
),
Positioned(
bottom: 0,
left: 0,
right: 0,
child: Container(
padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
decoration: BoxDecoration(
gradient: LinearGradient(
colors: [Colors.transparent, Colors.black.withOpacity(0.85)],
begin: Alignment.topCenter,
end: Alignment.bottomCenter,
),
),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
SliderTheme(
data: SliderTheme.of(context).copyWith(
trackHeight: 3.5,
thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.0),
overlayShape: const RoundSliderOverlayShape(overlayRadius: 12.0),
activeTrackColor: AppColors.primaryNeonViolet,
inactiveTrackColor: Colors.white.withOpacity(0.3),
thumbColor: Colors.white,
),
child: Slider(
value: _currentSeconds,
min: 0.0,
max: _totalSeconds,
onChanged: (val) {
setState(() => _currentSeconds = val);
},
),
),
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(
'${_formatDuration(_currentSeconds)} / ${_formatDuration(_totalSeconds)}',
style: GoogleFonts.inter(
color: Colors.white.withOpacity(0.9),
fontSize: 11,
fontWeight: FontWeight.w600,
),
),
Row(
children: [
GestureDetector(
onTap: () => setState(() => _isMuted = !_isMuted),
child: Icon(
_isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
color: Colors.white,
size: 18,
),
),
const SizedBox(width: 14),
const Icon(
Icons.fullscreen_rounded,
color: Colors.white,
size: 20,
),
],
),
],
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
}

/// ==============================================================
/// 7. ABOUT US / HOW EVOLVS WORKS SCREEN
/// ==============================================================

class AboutUsScreen extends StatelessWidget {
const AboutUsScreen({super.key});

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
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
decoration: BoxDecoration(
color: AppColors.pureWhite,
borderRadius: BorderRadius.circular(24),
border: Border.all(color: Colors.black, width: 1.5),
),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
IconButton(
icon: const Icon(Icons.arrow_back, color: AppColors.textBlack),
onPressed: () => Navigator.pop(context),
),
const EvolvsLogo(),
Row(
children: [
IconButton(
icon: const Icon(Icons.login_rounded, color: AppColors.textBlack),
onPressed: () {
Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (context) => const AuthScreen(isLogin: true)),
);
},
),
GestureDetector(
onTap: () {
Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (context) => const AuthScreen(isLogin: false)),
);
},
child: Container(
padding: const EdgeInsets.all(8),
decoration: const BoxDecoration(
color: AppColors.accentPurple,
shape: BoxShape.circle,
),
child: const Icon(Icons.person_add_alt_1_rounded, size: 18, color: Colors.white),
),
),
],
),
],
),
),
const SizedBox(height: 28),

Text(
'About Us',
style: GoogleFonts.inter(
color: Colors.white,
fontWeight: FontWeight.w700,
fontSize: 16,
),
),
const SizedBox(height: 8),

Text(
'BUILT FOR PEOPLE\nWHO WANT TO\nEVOLVE.',
textAlign: TextAlign.center,
style: GoogleFonts.inter(
fontSize: 32,
fontWeight: FontWeight.w900,
color: Colors.white,
letterSpacing: -0.5,
height: 1.15,
),
),
const SizedBox(height: 14),

Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),
child: Text(
'Evolvs is a human growth network. Discover skills, share what you know, and connect with people who help you grow.',
textAlign: TextAlign.center,
style: GoogleFonts.inter(
color: Colors.white.withOpacity(0.92),
fontSize: 14,
height: 1.4,
),
),
),
const SizedBox(height: 20),

const EvolvsVideoPlayer(),
const SizedBox(height: 12),

Text(
'Watch our story in under two minutes.',
style: GoogleFonts.inter(
color: Colors.white,
fontSize: 13,
fontWeight: FontWeight.w600,
),
),
const SizedBox(height: 22),

Row(
children: [
Expanded(child: _buildMetricCard('10K+', 'Learners')),
const SizedBox(width: 12),
Expanded(child: _buildMetricCard('50+', 'Skill areas')),
],
),
const SizedBox(height: 12),

Row(
children: [
Expanded(child: _buildMetricCard('1M+', 'Reactions shared')),
const SizedBox(width: 12),
Expanded(child: _buildMetricCard('100%', 'Made in India')),
],
),
const SizedBox(height: 18),

Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF9835F5), Color(0xFF7A15E5)],
begin: Alignment.topLeft,
end: Alignment.bottomRight,
),
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.black, width: 1.8),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'Our mission',
style: GoogleFonts.inter(
fontSize: 20,
fontWeight: FontWeight.w800,
color: Colors.white,
),
),
const SizedBox(height: 12),
Text(
'To turn screen time into growth time. We want every hour spent on Evolvs to teach you something, connect you with someone, or move you closer to a goal.',
style: GoogleFonts.inter(
fontSize: 13.5,
color: Colors.white.withOpacity(0.95),
height: 1.45,
),
),
],
),
),
const SizedBox(height: 14),

Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.black, width: 1.8),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'Our vision',
style: GoogleFonts.inter(
fontSize: 20,
fontWeight: FontWeight.w800,
color: AppColors.textBlack,
),
),
const SizedBox(height: 12),
Text(
'A world where learning is social, kind and rewarding, and where anyone, anywhere in India, can find their people and grow with them.',
style: GoogleFonts.inter(
fontSize: 13.5,
color: const Color(0xFF374151),
height: 1.45,
),
),
],
),
),
const SizedBox(height: 30),

Text(
'HOW EVOLVS WORKS',
style: GoogleFonts.inter(
fontSize: 26,
fontWeight: FontWeight.w900,
color: Colors.white,
letterSpacing: -0.5,
),
),
const SizedBox(height: 16),

_buildNumberedCard(
number: '1',
icon: Icons.explore_outlined,
title: 'Discover',
description: 'Pick the skills you can do, are learning, or are curious about.',
),
const SizedBox(height: 14),
_buildNumberedCard(
number: '2',
icon: Icons.share_outlined,
title: 'Share',
description: 'Post images, short videos and documents about what you learn.',
),
const SizedBox(height: 14),
_buildNumberedCard(
number: '3',
icon: Icons.people_outline_rounded,
title: 'Connect',
description: 'Find people who help you grow and learn together.',
),
const SizedBox(height: 14),
_buildNumberedCard(
number: '4',
icon: Icons.adjust_rounded,
title: 'Evolve',
description: 'Track appreciation, helpful and learned counts as you grow.',
),
const SizedBox(height: 30),

Text(
'WHAT WE BELIEVE IN',
style: GoogleFonts.inter(
fontSize: 26,
fontWeight: FontWeight.w900,
color: Colors.white,
letterSpacing: -0.5,
),
),
const SizedBox(height: 16),

_buildBelieveCard(
icon: Icons.menu_book_rounded,
title: 'Learning first',
description: 'Every feature is built to help you learn something, not just scroll.',
),
const SizedBox(height: 14),
_buildBelieveCard(
icon: Icons.group_outlined,
title: 'Community',
description: 'Growth is faster with people. We build real connections, not follower counts.',
),
const SizedBox(height: 14),
_buildBelieveCard(
icon: Icons.auto_awesome_outlined,
title: 'Positive space',
description: 'Appreciation, helpful and learned reactions keep the feed kind and useful.',
),
const SizedBox(height: 24),

Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(22),
border: Border.all(color: Colors.black, width: 1.8),
),
child: Column(
children: [
Text(
'READY TO START EVOLVING?',
textAlign: TextAlign.center,
style: GoogleFonts.inter(
fontSize: 22,
fontWeight: FontWeight.w900,
color: AppColors.textBlack,
letterSpacing: -0.5,
),
),
const SizedBox(height: 10),
Text(
'Join Evolvs today and make your time online count.',
textAlign: TextAlign.center,
style: GoogleFonts.inter(
fontSize: 14,
color: AppColors.textMuted,
height: 1.35,
),
),
const SizedBox(height: 20),

SizedBox(
width: double.infinity,
height: 48,
child: ElevatedButton(
onPressed: () {
Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (context) => const AuthScreen(isLogin: false),
),
);
},
style: ElevatedButton.styleFrom(
backgroundColor: AppColors.textBlack,
foregroundColor: Colors.white,
elevation: 0,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),
child: Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
'Join Evolvs',
style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700),
),
const SizedBox(width: 6),
const Icon(Icons.arrow_outward_rounded, size: 16),
],
),
),
),
const SizedBox(height: 12),

SizedBox(
width: double.infinity,
height: 48,
child: OutlinedButton(
onPressed: () {
Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (context) => const AuthScreen(isLogin: true),
),
);
},
style: OutlinedButton.styleFrom(
side: const BorderSide(color: Colors.black, width: 1.5),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
backgroundColor: Colors.white,
),
child: Text(
'I already have an account',
style: GoogleFonts.inter(
fontSize: 14,
fontWeight: FontWeight.w700,
color: AppColors.textBlack,
),
),
),
),
],
),
),
const SizedBox(height: 24),

Text(
'© 2026 Evolvs. All rights reserved.  Terms  Privacy',
style: GoogleFonts.inter(
color: Colors.white.withOpacity(0.9),
fontSize: 12,
fontWeight: FontWeight.w500,
),
),
const SizedBox(height: 20),
],
),
),
),
);
}

Widget _buildMetricCard(String value, String label) {
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: Colors.black, width: 1.8),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
value,
style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.textBlack),
),
const SizedBox(height: 4),
Text(
label,
style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF4B5563)),
),
],
),
);
}

Widget _buildNumberedCard({
required String number,
required IconData icon,
required String title,
required String description,
}) {
return Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.black, width: 1.8),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
color: const Color(0xFFF3E8FF),
borderRadius: BorderRadius.circular(12),
),
child: Icon(icon, color: AppColors.accentPurple, size: 22),
),
Text(
number,
style: GoogleFonts.inter(
fontSize: 28,
fontWeight: FontWeight.w900,
color: const Color(0xFFE9D5FF),
),
),
],
),
const SizedBox(height: 14),
Text(
title,
style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textBlack),
),
const SizedBox(height: 6),
Text(
description,
style: GoogleFonts.inter(fontSize: 13.5, color: const Color(0xFF4B5563), height: 1.35),
),
],
),
);
}

Widget _buildBelieveCard({
required IconData icon,
required String title,
required String description,
}) {
return Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.black, width: 1.8),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
color: const Color(0xFFF3E8FF),
borderRadius: BorderRadius.circular(12),
),
child: Icon(icon, color: AppColors.accentPurple, size: 22),
),
const SizedBox(height: 14),
Text(
title,
style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textBlack),
),
const SizedBox(height: 6),
Text(
description,
style: GoogleFonts.inter(fontSize: 13.5, color: const Color(0xFF4B5563), height: 1.35),
),
],
),
);
}
}

/// ==============================================================
/// 8. AUTH SCREEN (LOGIN & SIGN UP)
/// ==============================================================
