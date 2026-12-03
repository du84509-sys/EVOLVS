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
