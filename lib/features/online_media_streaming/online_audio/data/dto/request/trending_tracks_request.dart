import 'package:maxler_player/core/constants/online_media/trending_time.dart';

class TrendingTracksRequest {
  final int limit;
  final int offset;
  final TrendingTime time;
  final String? genre;
  final String? userId;
  final String? countryCode;

  const TrendingTracksRequest({
    this.limit = 10,
    this.offset = 0,
    this.time = TrendingTime.week,
    this.genre,
    this.userId,
    this.countryCode,
  });

  Map<String, dynamic> toJson() {
    return {
      'limit': limit,
      'offset': offset,
      'time': time.name,
      if (genre != null) 'genre': genre,
      if (userId != null) 'user_id': userId,
      if (countryCode != null) 'country_code': countryCode,
    };
  }
}
