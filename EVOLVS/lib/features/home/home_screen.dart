import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_shared.dart';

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
Text(
'Upload photos',
style: GoogleFonts.inter(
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
child: Text(
'Choose Photos',
style: GoogleFonts.inter(fontSize: 12, color: AppColors.textBlack, fontWeight: FontWeight.w600),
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
hintStyle: GoogleFonts.inter(color: Colors.grey.shade400, fontSize: 13),
border: InputBorder.none,
isDense: true,
contentPadding: EdgeInsets.zero,
),
),
Align(
alignment: Alignment.bottomRight,
child: Text(
'$_charCount/2200',
style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMuted),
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
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
const Icon(Icons.bookmark_outline_rounded, size: 14, color: AppColors.accentPurple),
const SizedBox(width: 4),
Text(
'Choose Skill',
style: GoogleFonts.inter(fontSize: 12, color: AppColors.accentPurple, fontWeight: FontWeight.w600),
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
child: Text(
'Post',
style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 13),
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
Text(label, style: GoogleFonts.inter(fontSize: 12, color: textColor, fontWeight: FontWeight.w600)),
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
style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.textBlack),
),
Text(
post.roleDate,
style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 11),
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
style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textBlack),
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
style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.purpleChipText),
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
style: GoogleFonts.inter(fontSize: 13, color: AppColors.textBlack),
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
color: Colors.black.withOpacity(0.75),
borderRadius: BorderRadius.circular(16),
),
child: Text(
'Tap to view full image',
style: GoogleFonts.inter(color: AppColors.pureWhite, fontSize: 11, fontWeight: FontWeight.w500),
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
style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textBlack),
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
Text(count, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
],
);
}
}

/// ==============================================================
/// 11. DISCOVER SCREEN (100% MATCHED TO SCREENSHOTS)
/// ==============================================================
