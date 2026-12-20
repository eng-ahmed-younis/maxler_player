class OnlineTrackDto {
  final String id;
  final String title;
  final String artistName;
  final String? artistId;
  final String? artistHandle;
  final String? genre;
  final int durationSec;
  final String? artworkUrl;
  final String? description;
  final int playCount;
  final int favoriteCount;

  const OnlineTrackDto({
    required this.id,
    required this.title,
    required this.artistName,
    this.artistId,
    this.artistHandle,
    this.genre,
    required this.durationSec,
    this.artworkUrl,
    this.description,
    this.playCount = 0,
    this.favoriteCount = 0,
  });

  factory OnlineTrackDto.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>?;
    final artwork = json['artwork'] as Map<String, dynamic>?;

    return OnlineTrackDto(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Unknown Title',
      artistName: user?['name'] as String? ?? 'Unknown Artist',
      artistId: user?['id'] as String?,
      artistHandle: user?['handle'] as String?,
      genre: json['genre'] as String?,
      durationSec: (json['duration'] as num?)?.toInt() ?? 0,
      artworkUrl: artwork?['480x480'] as String? ?? artwork?['150x150'] as String?,
      description: json['description'] as String?,
      playCount: (json['play_count'] as num?)?.toInt() ?? 0,
      favoriteCount: (json['favorite_count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'user': {
        'name': artistName,
        if (artistId != null) 'id': artistId,
        if (artistHandle != null) 'handle': artistHandle,
      },
      if (genre != null) 'genre': genre,
      'duration': durationSec,
      if (artworkUrl != null) 'artwork': {'480x480': artworkUrl},
      if (description != null) 'description': description,
      'play_count': playCount,
      'favorite_count': favoriteCount,
    };
  }
}
