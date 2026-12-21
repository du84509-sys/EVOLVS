import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Neo-Brutalist Color Palette
  static const Color primaryBrand    = Color(0xFF8F18F0); // Vibrant Purple
  static const Color secondaryAccent = Color(0xFFFF3B60); // Hot Crimson / Rose
  static const Color highlightAccent = Color(0xFFFFB800); // Electric Amber
  static const Color freshAccent     = Color(0xFF00D2C8); // Vibrant Teal
  static const Color lightAccent     = Color(0xFF8BFF80); // Energetic Mint
  static const Color midnightInk     = Color(0xFF0F1117); // Base / Outlines
  static const Color softIceTint     = Color(0xFFF4F5FB); // Background Tint
  static const Color pureWhite       = Color(0xFFFFFFFF); // Surface Base

  // Aliases for compatibility
  static const Color primaryNeonViolet = primaryBrand;
  static const Color primaryVioletDark = primaryBrand;
  static const Color accentPurple      = primaryBrand;
  static const Color landingBgPurple   = primaryBrand;
  static const Color postButtonLilac   = primaryBrand;

  static const Color purpleChipBg      = Color(0xFFF3E8FF);
  static const Color purpleChipBorder  = Color(0xFFE9D4FD);
  static const Color purpleChipText    = primaryBrand;

  static const Color amberChipBg       = Color(0xFFFEF6E6);
  static const Color amberChipBorder   = Color(0xFFFEDEA9);
  static const Color amberChipText     = highlightAccent;

  static const Color appBackground     = softIceTint;
  static const Color cardBorder        = midnightInk;
  static const Color dividerColor      = Color(0xFFEDEDF2);

  static const Color textBlack         = midnightInk;
  static const Color textMuted         = Color(0xFF6B7280);
  static const Color iconGray          = Color(0xFF4B5563);
  static const Color inputBorder       = Color(0xFFE5E7EB);

  static const Color logoOrangeDot     = highlightAccent;
}

/// ==============================================================
/// HELPER: SAFE NETWORK AVATAR
/// ==============================================================
Widget buildSafeAvatar(String url, {double radius = 18}) {
return CircleAvatar(
radius: radius,
backgroundColor: const Color(0xFFE5E7EB),
child: ClipOval(
child: Image.network(
url,
width: radius * 2,
height: radius * 2,
fit: BoxFit.cover,
errorBuilder: (context, error, stackTrace) => Icon(
Icons.person,
size: radius * 1.2,
color: AppColors.iconGray,
),
),
),
);
}

/// ==============================================================
/// 2. LOCAL DATA MODELS & API MODELS FOR DISCOVER
/// ==============================================================

class PostItem {
final String authorName;
final String roleDate;
final String avatarUrl;
final List<String> tags;
final String caption;
final String imageUrl;
int likes;
int sparks;
int checks;
int comments;
bool isConnected;
bool isLiked;

PostItem({
required this.authorName,
required this.roleDate,
required this.avatarUrl,
required this.tags,
required this.caption,
required this.imageUrl,
required this.likes,
required this.sparks,
required this.checks,
required this.comments,
this.isConnected = false,
this.isLiked = false,
});
}

class CuriosityTopic {
final String id;
final String title;
final int postCount;
final IconData icon;
final List<Color> gradientColors;

CuriosityTopic({
required this.id,
required this.title,
required this.postCount,
required this.icon,
required this.gradientColors,
});

factory CuriosityTopic.fromJson(Map<String, dynamic> json) {
return CuriosityTopic(
id: json['id']?.toString() ?? '',
title: json['title'] ?? 'Skill',
postCount: json['post_count'] ?? json['postsCount'] ?? 0,
icon: Icons.code_rounded,
gradientColors: const [AppColors.accentPurple, AppColors.primaryNeonViolet],
);
}
}

class LearnerProfile {
final String id;
final String handle;
final String role;
final String avatarUrl;
final int rank;
final int postsCount;
final int reactionsCount;
final int likes;
final int sparks;
final int checks;
bool isConnected;

LearnerProfile({
required this.id,
required this.handle,
required this.role,
required this.avatarUrl,
required this.rank,
required this.postsCount,
required this.reactionsCount,
this.likes = 0,
this.sparks = 0,
this.checks = 0,
this.isConnected = false,
});

factory LearnerProfile.fromJson(Map<String, dynamic> json) {
return LearnerProfile(
id: json['id']?.toString() ?? '',
handle: json['handle'] ?? json['username'] ?? '@user',
role: json['role'] ?? 'Student',
avatarUrl: json['avatar_url'] ?? json['profile_pic'] ?? '',
rank: json['rank'] ?? 1,
postsCount: json['posts_count'] ?? 0,
reactionsCount: json['reactions_count'] ?? 0,
likes: json['likes_count'] ?? 0,
sparks: json['sparks_count'] ?? 0,
checks: json['checks_count'] ?? 0,
isConnected: json['is_connected'] ?? false,
);
}
}

/// ==============================================================
/// 3. DISCOVER API SERVICE (MATCHED TO SCREENSHOTS)
/// ==============================================================

class DiscoverApiService {
static const String baseUrl = 'https://api.evolvs.com';

static Future<List<CuriosityTopic>> fetchCuriosities() async {
return [
CuriosityTopic(
id: '1',
title: 'Python',
postCount: 13,
icon: Icons.code_rounded,
gradientColors: const [Color(0xFFA824F7), Color(0xFF9333EA)],
),
CuriosityTopic(
id: '2',
title: 'Cybersecurity',
postCount: 6,
icon: Icons.auto_awesome_rounded,
gradientColors: const [Color(0xFFA824F7), Color(0xFF9333EA)],
),
CuriosityTopic(
id: '3',
title: 'AI/ML',
postCount: 2,
icon: Icons.auto_awesome_rounded,
gradientColors: const [Color(0xFFA824F7), Color(0xFF9333EA)],
),
CuriosityTopic(
id: '4',
title: 'Flutter & Dart',
postCount: 9,
icon: Icons.flutter_dash_rounded,
gradientColors: const [Color(0xFFA824F7), Color(0xFF9333EA)],
),
];
}

static Future<List<LearnerProfile>> fetchPeople({String query = ''}) async {
final all = [
LearnerProfile(
id: '101',
handle: '@vaishali_2801',
role: 'Student',
avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150',
rank: 1,
postsCount: 11,
reactionsCount: 58,
likes: 20,
sparks: 18,
checks: 20,
isConnected: false,
),
LearnerProfile(
id: '102',
handle: '@mahi_dodiya124',
role: 'Student',
avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
rank: 2,
postsCount: 9,
reactionsCount: 41,
likes: 13,
sparks: 12,
checks: 16,
isConnected: false,
),
LearnerProfile(
id: '103',
handle: '@aryan_dev',
role: 'Developer',
avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
rank: 3,
postsCount: 2,
reactionsCount: 24,
likes: 7,
sparks: 10,
checks: 7,
isConnected: false,
),
];

if (query.trim().isEmpty) return all;
return all.where((p) => p.handle.toLowerCase().contains(query.toLowerCase())).toList();
}

static Future<bool> toggleConnect(String userId) async {
return true;
}
}

/// ==============================================================
/// 4. MAIN APPLICATION (STARTS AT LANDING PAGE)
/// ==============================================================

class EvolvsLogo extends StatelessWidget {
const EvolvsLogo({super.key});

@override
Widget build(BuildContext context) {
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisSize: MainAxisSize.min,
children: [
Stack(
clipBehavior: Clip.none,
children: [
Text(
'evolvs',
style: GoogleFonts.dmSans(
fontSize: 24,
fontWeight: FontWeight.w900,
letterSpacing: -1.2,
color: AppColors.textBlack,
),
),
Positioned(
bottom: 2,
left: 0,
child: Container(
width: 14,
height: 3.5,
decoration: BoxDecoration(
color: AppColors.accentPurple,
borderRadius: BorderRadius.circular(4),
),
),
),
Positioned(
bottom: 1,
right: -5,
child: Container(
width: 6,
height: 6,
decoration: const BoxDecoration(
color: AppColors.logoOrangeDot,
shape: BoxShape.circle,
),
),
),
],
),
const SizedBox(height: 1),
Text(
'A HUMAN GROWTH NETWORK',
style: GoogleFonts.inter(
fontSize: 5.5,
fontWeight: FontWeight.w800,
letterSpacing: 0.9,
color: AppColors.textBlack,
),
),
],
);
}
}

/// ==============================================================
/// 15. MY LEARNING SCREEN
/// ==============================================================
