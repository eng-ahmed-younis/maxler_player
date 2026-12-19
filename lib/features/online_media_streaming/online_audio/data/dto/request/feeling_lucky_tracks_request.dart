class FeelingLuckyTracksRequest {
  final int limit;
  final String? userId;
  final int? minFollowers;

  const FeelingLuckyTracksRequest({
    this.limit = 10,
    this.userId,
    this.minFollowers,
  });

  Map<String, dynamic> toJson() {
    return {
      'limit': limit,
      if (userId != null) 'user_id': userId,
      if (minFollowers != null) 'min_followers': minFollowers,
    };
  }
}
