import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EvolvsApp());
}

/// ==============================================================
/// 1. EXACT BRAND COLOR PALETTE
/// ==============================================================
class AppColors {
  static const Color primaryNeonViolet = Color(0xFFA824F7);
  static const Color primaryVioletDark = Color(0xFF8F1BF5);
  static const Color accentPurple      = Color(0xFF9333EA);
  static const Color postButtonLilac   = Color(0xFFC484F8);

  static const Color purpleChipBg      = Color(0xFFF3E8FF);
  static const Color purpleChipBorder  = Color(0xFFE9D4FD);
  static const Color purpleChipText    = Color(0xFF8B2BE2);

  static const Color amberChipBg       = Color(0xFFFEF6E6);
  static const Color amberChipBorder   = Color(0xFFFEDEA9);
  static const Color amberChipText     = Color(0xFF8A450A);

  static const Color appBackground     = Color(0xFFF5F6FA);
  static const Color pureWhite         = Color(0xFFFFFFFF);
  static const Color cardBorder        = Color(0xFFEBEBF2);
  static const Color dividerColor      = Color(0xFFEDEDF2);

  static const Color textBlack         = Color(0xFF111827);
  static const Color textMuted         = Color(0xFF6B7280);
  static const Color iconGray          = Color(0xFF4B5563);
  static const Color inputBorder       = Color(0xFFE5E7EB);

  static const Color logoOrangeDot     = Color(0xFFFF5B00);
}

/// ==============================================================
/// HELPER: SAFE NETWORK AVATAR (Prevents Black Screen on Phone)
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
/// 2. LOCAL DATA MODELS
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

/// ==============================================================
/// 3. MAIN APPLICATION & NAVIGATION SHELL
/// ==============================================================
class EvolvsApp extends StatelessWidget {
  const EvolvsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'evolvs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.appBackground,
        primaryColor: AppColors.accentPurple,
        fontFamily: GoogleFonts.inter().fontFamily,
      ),
      home: const MainNavigationShell(),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentScreenIndex = 0; // 0 = Home, 1 = Profile

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: EvolvsDrawer(
        currentIndex: _currentScreenIndex,
        onNavigate: (index) {
          setState(() => _currentScreenIndex = index);
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopHeader(),
            Expanded(
              child: _currentScreenIndex == 0
                  ? const HomeScreen()
                  : const ProfileScreen(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.pureWhite,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder, width: 1)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            icon: const Icon(Icons.menu_rounded, color: AppColors.textBlack, size: 28),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 14),
          const EvolvsLogo(),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune_rounded, color: AppColors.textBlack, size: 22),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.pureWhite,
        border: Border(top: BorderSide(color: AppColors.cardBorder, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () => setState(() => _currentScreenIndex = 0),
                icon: Icon(
                  _currentScreenIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
                  color: _currentScreenIndex == 0 ? AppColors.accentPurple : AppColors.textBlack,
                  size: 26,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search_rounded, color: AppColors.textBlack, size: 26),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.textBlack, size: 24),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textBlack, size: 26),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.grid_view_rounded, color: AppColors.textBlack, size: 24),
              ),
              GestureDetector(
                onTap: () => setState(() => _currentScreenIndex = 1),
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _currentScreenIndex == 1 ? AppColors.accentPurple : Colors.transparent,
                      width: 2.2,
                    ),
                  ),
                  child: buildSafeAvatar('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150', radius: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ==============================================================
/// 4. HOME SCREEN
/// ==============================================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _captionController = TextEditingController();
  int _charCount = 0;
  String _selectedMediaType = 'photo';

  final List<PostItem> _posts = [
    PostItem(
      authorName: "Tirth Nagani",
      roleDate: "Community Member · 11/18/2026",
      avatarUrl: "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150",
      tags: ["DevOps", "Graphic Design"],
      caption: "Atla badha photos km thai chhe post",
      imageUrl: "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=900",
      likes: 2,
      sparks: 2,
      checks: 3,
      comments: 0,
    ),
    PostItem(
      authorName: "Tirth Nagani",
      roleDate: "Community Member · 11/18/2026",
      tags: ["Cybersecurity"],
      caption: "Lakhvu jaruri chhe mare no lskhvu hoi to",
      avatarUrl: "https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=150",
      imageUrl: "https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=900",
      likes: 5,
      sparks: 4,
      checks: 1,
      comments: 2,
    ),
  ];

  void _handleCreatePost() {
    final text = _captionController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _posts.insert(
        0,
        PostItem(
          authorName: "Dhruv Upadhyay",
          roleDate: "Community Member · Just now",
          avatarUrl: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150",
          tags: ["Python", "UI/UX"],
          caption: text,
          imageUrl: "https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=900",
          likes: 0,
          sparks: 0,
          checks: 0,
          comments: 0,
        ),
      );
      _captionController.clear();
      _charCount = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Post published successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      children: [
        _buildCreatePostCard(),
        const SizedBox(height: 14),
        ..._posts.map((post) => Padding(
          padding: const EdgeInsets.only(bottom: 14.0),
          child: _buildPostCard(post),
        )),
      ],
    );
  }

  Widget _buildCreatePostCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              buildSafeAvatar('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150', radius: 18),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Upload photos',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                      side: const BorderSide(color: AppColors.inputBorder),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      minimumSize: const Size(60, 32),
                    ),
                    child: const Text(
                      'Choose Photos',
                      style: TextStyle(fontSize: 12, color: AppColors.textBlack, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.pureWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _captionController,
                  maxLines: 3,
                  maxLength: 2200,
                  buildCounter: (context, {required currentLength, required isFocused, maxLength}) => null,
                  onChanged: (val) => setState(() => _charCount = val.length),
                  decoration: InputDecoration(
                    hintText: 'Write a caption for your post...',
                    hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    '$_charCount/2200',
                    style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.accentPurple, width: 1.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.bookmark_outline_rounded, size: 14, color: AppColors.accentPurple),
                SizedBox(width: 4),
                Text(
                  'Choose Skill',
                  style: TextStyle(fontSize: 12, color: AppColors.accentPurple, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildMediaPill(
                icon: Icons.movie_outlined,
                label: 'Short Video',
                isSelected: _selectedMediaType == 'video',
                onTap: () => setState(() => _selectedMediaType = 'video'),
              ),
              _buildMediaPill(
                icon: Icons.photo_library_outlined,
                label: 'Photos',
                isSelected: _selectedMediaType == 'photo',
                onTap: () => setState(() => _selectedMediaType = 'photo'),
              ),
              _buildMediaPill(
                icon: Icons.insert_drive_file_outlined,
                label: 'Document',
                isSelected: _selectedMediaType == 'document',
                onTap: () => setState(() => _selectedMediaType = 'document'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: _handleCreatePost,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.postButtonLilac,
                foregroundColor: AppColors.pureWhite,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
              ),
              child: const Text(
                'Post',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaPill({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final activeColor = isSelected ? AppColors.accentPurple : AppColors.inputBorder;
    final textColor = isSelected ? AppColors.accentPurple : AppColors.textBlack;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.pureWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: activeColor, width: isSelected ? 1.5 : 1.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontSize: 12, color: textColor, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildPostCard(PostItem post) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              children: [
                buildSafeAvatar(post.avatarUrl, radius: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.authorName,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.textBlack),
                      ),
                      Text(
                        post.roleDate,
                        style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => setState(() => post.isConnected = !post.isConnected),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                    side: const BorderSide(color: AppColors.textBlack, width: 1.4),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    minimumSize: const Size(60, 30),
                  ),
                  child: Text(
                    post.isConnected ? 'Connected' : '+ Connect',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textBlack),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Wrap(
              spacing: 8,
              children: post.tags
                  .map((t) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.purpleChipBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  t,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.purpleChipText),
                ),
              ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Text(
              post.caption,
              style: const TextStyle(fontSize: 13, color: AppColors.textBlack),
            ),
          ),
          const SizedBox(height: 10),
          if (post.imageUrl.isNotEmpty)
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                ClipRRect(
                  child: Image.network(
                    post.imageUrl,
                    height: 340,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 200,
                      color: Colors.grey.shade200,
                      child: const Center(child: Icon(Icons.broken_image, color: Colors.grey, size: 40)),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'Tap to view full image',
                      style: TextStyle(color: AppColors.pureWhite, fontSize: 11, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ],
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      post.isLiked = !post.isLiked;
                      post.likes += post.isLiked ? 1 : -1;
                    });
                  },
                  child: Row(
                    children: [
                      Icon(
                        post.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        size: 20,
                        color: post.isLiked ? Colors.red : AppColors.textBlack,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${post.likes}',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textBlack),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                _buildEngageItem(Icons.auto_awesome_outlined, '${post.sparks}'),
                const SizedBox(width: 14),
                _buildEngageItem(Icons.check_circle_outline_rounded, '${post.checks}'),
                const SizedBox(width: 14),
                _buildEngageItem(Icons.chat_bubble_outline_rounded, '${post.comments}'),
                const Spacer(),
                const Icon(Icons.more_horiz_rounded, color: AppColors.iconGray),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEngageItem(IconData icon, String count) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textBlack),
        const SizedBox(width: 4),
        Text(count, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
      ],
    );
  }
}

/// ==============================================================
/// 5. PROFILE SCREEN
/// ==============================================================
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
            const Text(
              'My Profile',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textBlack),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.bar_chart_rounded, size: 16, color: AppColors.accentPurple),
              label: const Text(
                'Overview',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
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
                label: const Text(
                  'Edit Profile',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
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
          const Text(
            'Dhruv Upadhyay',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textBlack),
          ),
          const SizedBox(height: 2),
          const Text(
            '@dhruvupadhyay',
            style: TextStyle(fontSize: 13, color: AppColors.textMuted),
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
                child: const Row(
                  children: [
                    Icon(Icons.shopping_bag_outlined, size: 14, color: AppColors.accentPurple),
                    SizedBox(width: 4),
                    Text(
                      'Student',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 14, color: AppColors.textMuted),
                  SizedBox(width: 2),
                  Text(
                    'India',
                    style: TextStyle(fontSize: 12, color: AppColors.textMuted),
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
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textBlack),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.8),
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
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Skills & Curiosities',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textBlack),
              ),
              Text(
                'Edit',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accentPurple),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.check_circle_outline_rounded, size: 14, color: AppColors.textMuted),
              SizedBox(width: 6),
              Text(
                'SKILLS I CAN DO',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.7),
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
          const Row(
            children: [
              Icon(Icons.adjust_rounded, size: 14, color: AppColors.textMuted),
              SizedBox(width: 6),
              Text(
                'AREAS OF CURIOSITY',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.7),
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
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: textColor),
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
            labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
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
                const Text(
                  'No posts yet',
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted),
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
/// 6. SIDE NAVIGATION DRAWER
/// ==============================================================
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
                      child: const Icon(Icons.close_rounded, size: 18, color: AppColors.textBlack),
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
                isActive: false,
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 8),

              _buildDrawerItem(
                icon: Icons.menu_book_rounded,
                label: 'My Learning',
                isActive: false,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyLearningScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              Text(
                'COMMUNITY',
                style: TextStyle(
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
                style: TextStyle(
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
                onTap: () => onNavigate(1),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.appBackground,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      buildSafeAvatar('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150', radius: 18),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dhruv Upadhyay',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textBlack),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '@dhruvupadhyay',
                              style: TextStyle(color: AppColors.textMuted, fontSize: 11),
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
                          border: Border.all(color: AppColors.inputBorder),
                        ),
                        child: const Icon(Icons.logout_rounded, size: 16, color: AppColors.iconGray),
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
            colors: [AppColors.primaryNeonViolet, AppColors.primaryVioletDark],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryNeonViolet.withValues(alpha: 0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          dense: true,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: Icon(icon, color: AppColors.pureWhite),
          title: Text(
            label,
            style: const TextStyle(color: AppColors.pureWhite, fontWeight: FontWeight.w700, fontSize: 14),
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
        style: const TextStyle(color: AppColors.textBlack, fontWeight: FontWeight.w600, fontSize: 14),
      ),
      onTap: onTap,
    );
  }
}

/// ==============================================================
/// 7. EVOLVS ACCURATE BRAND LOGO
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
            const Text(
              'evolvs',
              style: TextStyle(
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
        const Text(
          'A HUMAN GROWTH NETWORK',
          style: TextStyle(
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
/// 8. MY LEARNING SCREEN
/// ==============================================================
class MyLearningScreen extends StatefulWidget {
  const MyLearningScreen({super.key});

  @override
  State<MyLearningScreen> createState() => _MyLearningScreenState();
}

class _MyLearningScreenState extends State<MyLearningScreen> {
  int _currentNavIndex = 2; // 0: Home, 1: Discover, 2: My Learning, 3: Profile
  int _selectedPeriodIndex = 0; // 0: This month, 1: All time
  bool _showAllTopics = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFC),
      body: SafeArea(
        child: _buildCurrentBody(),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildCurrentBody() {
    if (_currentNavIndex == 3) {
      return const ProfileScreen();
    } else if (_currentNavIndex == 1) {
      return const Center(
        child: Text(
          'Discover',
          style: TextStyle(fontSize: 18, color: AppColors.textMuted),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopBar(),
          const SizedBox(height: 20),
          const Text(
            'My Learning',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E1435),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'A reflection of your curiosity, growth and learning journey.',
            style: TextStyle(fontSize: 14, color: Color(0xFF7E7A92)),
          ),
          const SizedBox(height: 6),
          const Text(
            '“A little progress each day adds up to big changes.”',
            style: TextStyle(
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: Color(0xFF4A4458),
            ),
          ),
          const SizedBox(height: 18),
          _buildMotivationBanner(),
          const SizedBox(height: 16),
          _buildStatsGrid(),
          const SizedBox(height: 16),
          _buildPostsExploredCard(),
          const SizedBox(height: 16),
          _buildContentExploredCard(),
          const SizedBox(height: 16),
          _buildSkillInterestCard(),
          const SizedBox(height: 16),
          _buildSkillsExploringCard(),
          const SizedBox(height: 16),
          _buildCuriosityTopicsCard(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Color(0xFF6B7280), size: 20),
                SizedBox(width: 8),
                Text(
                  'Search people...',
                  style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(23),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: const Icon(Icons.notifications_none_outlined, color: Color(0xFF1F2937)),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => setState(() => _currentNavIndex = 3),
          child: buildSafeAvatar('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150', radius: 23),
        ),
      ],
    );
  }

  Widget _buildMotivationBanner() {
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

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              _buildStatCard(
                icon: Icons.menu_book_rounded,
                iconColor: const Color(0xFF3B82F6),
                iconBg: const Color(0xFFEFF6FF),
                value: '40',
                title: 'Total explored posts',
                subtitle: '18 unique · 22 repeated',
                subtitleColor: const Color(0xFFD97706),
              ),
              const SizedBox(height: 12),
              _buildStatCard(
                icon: Icons.local_fire_department_rounded,
                iconColor: const Color(0xFFD97706),
                iconBg: const Color(0xFFFEF3C7),
                value: '0',
                title: 'Day streak',
                subtitle: 'No streak yet',
                subtitleColor: const Color(0xFFD97706),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              _buildStatCard(
                icon: Icons.layers_outlined,
                iconColor: const Color(0xFF10B981),
                iconBg: const Color(0xFFD1FAE5),
                value: '0',
                title: 'Total Learned',
              ),
              const SizedBox(height: 12),
              _buildStatCard(
                icon: Icons.thumb_up_alt_outlined,
                iconColor: const Color(0xFFEC4899),
                iconBg: const Color(0xFFFCE7F3),
                value: '0',
                title: 'Helpful reactions',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String value,
    required String title,
    String? subtitle,
    Color? subtitleColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1F2937)),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: subtitleColor ?? const Color(0xFF9CA3AF)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPostsExploredCard() {
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Posts explored',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildToggleButton('This month', _selectedPeriodIndex == 0, () {
                  setState(() => _selectedPeriodIndex = 0);
                }),
                _buildToggleButton('All time', _selectedPeriodIndex == 1, () {
                  setState(() => _selectedPeriodIndex = 1);
                }),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.remove_red_eye_outlined, color: Color(0xFF4F46E5), size: 22),
              ),
              const SizedBox(width: 14),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '18',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
                  ),
                  Text(
                    'unique posts this month',
                    style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              'No data last month',
              style: TextStyle(fontSize: 12, color: Color(0xFF9333EA), fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'All-time: 18',
            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFA855F7) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFF374151),
          ),
        ),
      ),
    );
  }

  Widget _buildContentExploredCard() {
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Content explored (this month)',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          ),
          const SizedBox(height: 16),
          _buildProgressRow(Icons.videocam_outlined, 'Short videos', 0, 0.0),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.text_fields_outlined, 'Text posts', 0, 0.0),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.image_outlined, 'Images', 18, 1.0, barColor: const Color(0xFFF43F5E)),
          const SizedBox(height: 14),
          _buildProgressRow(Icons.description_outlined, 'Documents', 0, 0.0),
        ],
      ),
    );
  }

  Widget _buildProgressRow(IconData icon, String title, int count, double progress, {Color barColor = const Color(0xFFE5E7EB)}) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF4B5563)),
        const SizedBox(width: 8),
        SizedBox(
          width: 105,
          child: Text(
            '$title\n($count)',
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF1F2937), height: 1.2),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 38,
          child: Text(
            '${(progress * 100).toInt()}%',
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF6B7280)),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillInterestCard() {
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skill interest (this month)',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(110, 110),
                      painter: DonutChartPainter(),
                    ),
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('38%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('Python', style: TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [
                    _buildLegendItem(const Color(0xFF3B82F6), 'Python', '38%'),
                    _buildLegendItem(const Color(0xFFA855F7), 'Cybersecurity', '19%'),
                    _buildLegendItem(const Color(0xFFF59E0B), 'JavaScript', '15%'),
                    _buildLegendItem(const Color(0xFFEC4899), 'AI/ML', '4%'),
                    _buildLegendItem(const Color(0xFF10B981), 'Cloud', '4%'),
                    _buildLegendItem(const Color(0xFF60A5FA), 'Other', '19%'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color dotColor, String title, String percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        children: [
          CircleAvatar(radius: 4.5, backgroundColor: dotColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(title, style: const TextStyle(fontSize: 13, color: Color(0xFF374151))),
          ),
          Text(percentage, style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
        ],
      ),
    );
  }

  Widget _buildSkillsExploringCard() {
    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Skills you're exploring",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildSkillChip('Python'),
              _buildSkillChip('AI/ML'),
              _buildSkillChip('UI/UX'),
              _buildSkillChip('Photography'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE9D5FF)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome_outlined, size: 16, color: Color(0xFFA855F7)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1F2937)),
          ),
        ],
      ),
    );
  }

  Widget _buildCuriosityTopicsCard() {
    final topics = [
      'Python', 'Cybersecurity', 'AI/ML', 'UI/UX',
      '3D', 'Animation', 'Photography', 'Storytelling', 'Entrepreneurship'
    ];

    return _buildContainerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Curiosity & Learning Topic',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
              ),
              GestureDetector(
                onTap: () {
                  setState(() => _showAllTopics = !_showAllTopics);
                },
                child: Text(
                  _showAllTopics ? 'Show less' : 'Show all',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFFA855F7)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: (_showAllTopics ? topics : topics.take(4)).map((t) => _buildTopicChip(t)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFCE8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFEF08A)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lightbulb_outline_rounded, size: 16, color: Color(0xFFCA8A04)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1F2937)),
          ),
        ],
      ),
    );
  }

  Widget _buildContainerWrapper({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: child,
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              _currentNavIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
              'Home',
              _currentNavIndex == 0,
              onTap: () => Navigator.pop(context),
            ),
            _buildNavItem(
              _currentNavIndex == 1 ? Icons.explore : Icons.explore_outlined,
              'Discover',
              _currentNavIndex == 1,
              onTap: () => setState(() => _currentNavIndex = 1),
            ),
            _buildNavItem(
              _currentNavIndex == 2 ? Icons.menu_book_rounded : Icons.menu_book_outlined,
              'My Learning',
              _currentNavIndex == 2,
              onTap: () => setState(() => _currentNavIndex = 2),
            ),
            _buildNavItem(
              _currentNavIndex == 3 ? Icons.person_rounded : Icons.person_outline,
              'Profile',
              _currentNavIndex == 3,
              onTap: () => setState(() => _currentNavIndex = 3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected, {VoidCallback? onTap}) {
    final color = isSelected ? const Color(0xFFA855F7) : const Color(0xFF9CA3AF);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom Donut Painter for exact visual segments
class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    const strokeWidth = 14.0;

    final segments = [
      {'val': 0.38, 'color': const Color(0xFF3B82F6)},
      {'val': 0.19, 'color': const Color(0xFFA855F7)},
      {'val': 0.15, 'color': const Color(0xFFF59E0B)},
      {'val': 0.04, 'color': const Color(0xFFEC4899)},
      {'val': 0.04, 'color': const Color(0xFF10B981)},
      {'val': 0.20, 'color': const Color(0xFF60A5FA)},
    ];

    double startAngle = -math.pi / 2;

    for (final seg in segments) {
      final sweepAngle = (seg['val'] as double) * 2 * math.pi;
      final paint = Paint()
        ..color = seg['color'] as Color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}