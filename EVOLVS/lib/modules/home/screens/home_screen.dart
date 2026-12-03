import 'package:flutter/material.dart';
import '../../../core/constants/current_user.dart';
import '../data/sample_posts.dart';
import '../models/post_item.dart';
import '../widgets/create_post_card.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _captionController = TextEditingController();
  int _charCount = 0;
  String _selectedMediaType = 'photo';
  final List<PostItem> _posts = samplePosts();

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  void _handleCreatePost() {
    final text = _captionController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _posts.insert(
        0,
        PostItem(
          authorName: "Dhruv Upadhyay",
          roleDate: "Community Member · Just now",
          avatarUrl: CurrentUser.avatarUrl,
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
        CreatePostCard(
          captionController: _captionController,
          charCount: _charCount,
          selectedMediaType: _selectedMediaType,
          onCaptionChanged: (val) => setState(() => _charCount = val.length),
          onMediaSelected: (type) => setState(() => _selectedMediaType = type),
          onPost: _handleCreatePost,
        ),
        const SizedBox(height: 14),
        ..._posts.map((post) => Padding(
              padding: const EdgeInsets.only(bottom: 14.0),
              child: PostCard(
                post: post,
                onConnect: () => setState(() => post.isConnected = !post.isConnected),
                onLike: () => setState(() {
                  post.isLiked = !post.isLiked;
                  post.likes += post.isLiked ? 1 : -1;
                }),
              ),
            )),
      ],
    );
  }
}
