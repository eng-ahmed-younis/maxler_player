class OnlineUser {
  final String id;
  final String handle;
  final String name;
  final String? bio;
  final String? avatarUrl;
  final int followerCount;
  final bool isVerified;
  final int trackCount;

  const OnlineUser({
    required this.id,
    required this.handle,
    required this.name,
    this.bio,
    this.avatarUrl,
    this.followerCount = 0,
    this.isVerified = false,
    this.trackCount = 0,
  });

  String get formattedFollowers {
    if (followerCount >= 1000000) {
      return '${(followerCount / 1000000).toStringAsFixed(1)}M';
    } else if (followerCount >= 1000) {
      return '${(followerCount / 1000).toStringAsFixed(1)}K';
    }
    return followerCount.toString();
  }
}
