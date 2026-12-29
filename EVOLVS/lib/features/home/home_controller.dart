import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_shared.dart';

class HomeController extends GetxController {
  final captionController = TextEditingController();
  final charCount = 0.obs;
  final selectedMediaType = 'photo'.obs;

  final posts = <PostItem>[
    PostItem(
      authorName: "Tirth Nagani",
      roleDate: "Community Member · 11/18/2026",
      avatarUrl:
          "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150",
      tags: ["DevOps", "Graphic Design"],
      caption: "Atla badha photos km thai chhe post",
      imageUrl:
          "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=900",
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
      avatarUrl:
          "https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=150",
      imageUrl:
          "https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=900",
      likes: 5,
      sparks: 4,
      checks: 1,
      comments: 2,
    ),
  ].obs;

  void updateCaption(String value) => charCount.value = value.length;

  void selectMediaType(String type) => selectedMediaType.value = type;

  bool createPost() {
    final text = captionController.text.trim();
    if (text.isEmpty) return false;

    posts.insert(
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
    captionController.clear();
    charCount.value = 0;
    return true;
  }

  void toggleConnection(PostItem post) {
    post.isConnected = !post.isConnected;
    posts.refresh();
  }

  void toggleLike(PostItem post) {
    post.isLiked = !post.isLiked;
    post.likes += post.isLiked ? 1 : -1;
    posts.refresh();
  }

  @override
  void onClose() {
    captionController.dispose();
    super.onClose();
  }
}
