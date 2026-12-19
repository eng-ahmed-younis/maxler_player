import 'package:maxler_player/core/constants/online_media/search_sort_method.dart';

class SearchTracksRequest {
  final String query;
  final int limit;
  final int offset;
  final List<String>? genres;
  final SearchSortMethod? sortMethod;
  final List<String>? moods;
  final String? onlyDownloadable;
  final String? includePurchaseable;
  final String? isPurchaseable;
  final String? hasDownloads;
  final List<String>? keys;
  final String? bpmMin;
  final String? bpmMax;

  const SearchTracksRequest({
    required this.query,
    this.limit = 10,
    this.offset = 0,
    this.genres,
    this.sortMethod,
    this.moods,
    this.onlyDownloadable,
    this.includePurchaseable,
    this.isPurchaseable,
    this.hasDownloads,
    this.keys,
    this.bpmMin,
    this.bpmMax,
  });

  Map<String, dynamic> toJson() {
    return {
      'query': query,
      'limit': limit,
      'offset': offset,
      if (genres != null) 'genre': genres,
      if (sortMethod != null) 'sort_method': sortMethod!.name,
      if (moods != null) 'mood': moods,
      if (onlyDownloadable != null) 'only_downloadable': onlyDownloadable,
      if (includePurchaseable != null) 'includePurchaseable': includePurchaseable,
      if (isPurchaseable != null) 'is_purchaseable': isPurchaseable,
      if (hasDownloads != null) 'has_downloads': hasDownloads,
      if (keys != null) 'key': keys,
      if (bpmMin != null) 'bpm_min': bpmMin,
      if (bpmMax != null) 'bpm_max': bpmMax,
    };
  }
}
