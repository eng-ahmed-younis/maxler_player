class OnlineUserDto {
  final String id;
  final String handle;
  final String name;
  final String? bio;
  final String? profilePicture150;
  final String? profilePicture480;
  final String? profilePicture1000;
  final int followerCount;
  final bool isVerified;
  final int trackCount;

  const OnlineUserDto({
    required this.id,
    required this.handle,
    required this.name,
    this.bio,
    this.profilePicture150,
    this.profilePicture480,
    this.profilePicture1000,
    this.followerCount = 0,
    this.isVerified = false,
    this.trackCount = 0,
  });

  factory OnlineUserDto.fromJson({required Map<String, dynamic> json}) {
    String? pic150;
    String? pic480;
    String? pic1000;

    final profilePictures = json['profile_picture'];
    if (profilePictures is Map<String, dynamic>) {
      pic150 = profilePictures['150x150'] as String?;
      pic480 = profilePictures['480x480'] as String?;
      pic1000 = profilePictures['1000x1000'] as String?;
    }

    return OnlineUserDto(
      id: json['id']?.toString() ?? json['user_id']?.toString() ?? '',
      handle: json['handle'] as String? ?? '',
      name: json['name'] as String? ?? json['handle'] as String? ?? 'Artist',
      bio: json['bio'] as String?,
      profilePicture150: pic150,
      profilePicture480: pic480,
      profilePicture1000: pic1000,
      followerCount: json['follower_count'] as int? ?? 0,
      isVerified: json['is_verified'] as bool? ?? false,
      trackCount: json['track_count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'handle': handle,
      'name': name,
      'bio': bio,
      'follower_count': followerCount,
      'is_verified': isVerified,
      'track_count': trackCount,
    };
  }
}
