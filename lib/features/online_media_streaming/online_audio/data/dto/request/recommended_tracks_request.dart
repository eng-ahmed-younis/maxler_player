import 'package:maxler_player/core/constants/online_media/trending_time.dart';

class RecommendedTracksRequest {
  final int limit;
  final String? genre;
  final TrendingTime? time;
  final List<int>? exclusionList;
  final String? userId;

  const RecommendedTracksRequest({
    this.limit = 10,
    this.genre,
    this.time,
    this.exclusionList,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return {
      'limit': limit,
      if (genre != null) 'genre': genre,
      if (time != null) 'time': time!.name,
      if (exclusionList != null) 'exclusion_list': exclusionList,
      if (userId != null) 'user_id': userId,
    };
  }
}
