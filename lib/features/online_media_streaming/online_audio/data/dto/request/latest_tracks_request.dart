class LatestTracksRequest {
  final int limit;
  final int offset;
  final String? userId;
  final String? genre;

  const LatestTracksRequest({
    this.limit = 10,
    this.offset = 0,
    this.userId,
    this.genre,
  });

  Map<String, dynamic> toJson() {
    return {
      'limit': limit,
      'offset': offset,
      if (userId != null) 'user_id': userId,
      if (genre != null) 'genre': genre,
    };
  }
}
