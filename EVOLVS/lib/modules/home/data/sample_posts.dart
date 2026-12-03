import '../models/post_item.dart';

// Returns a fresh list each time, as the original screen state did.
List<PostItem> samplePosts() => [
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
