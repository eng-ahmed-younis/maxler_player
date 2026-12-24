import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/network/network.dart';
import 'package:maxler_player/core/utils/country_provider.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/datasource/remote/api/online_audio_remote_datasource.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/feeling_lucky_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/latest_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/recommended_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/search_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/trending_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/online_user_dto.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/response/online_track_dto.dart';

@LazySingleton(as: OnlineAudioRemoteDataSource)
class OnlineAudioRemoteDataSourceImpl implements OnlineAudioRemoteDataSource {
  final ApiClient _apiClient;
  static const _maxCachedTrackPages = 32;
  final _tracksCache = <Object, List<OnlineTrackDto>>{};

  OnlineAudioRemoteDataSourceImpl(this._apiClient);

  List<OnlineTrackDto>? _readCachedTracks(Object key) {
    // Move a hit to the end so the oldest unused page is evicted first.
    final tracks = _tracksCache.remove(key);
    if (tracks != null) _tracksCache[key] = tracks;
    return tracks;
  }

  void _cacheTracks(
    Object key,
    List<OnlineTrackDto> tracks,
    CancelToken? cancelToken,
  ) {
    if (cancelToken?.isCancelled ?? false) return;

    _tracksCache.remove(key);
    _tracksCache[key] = List.unmodifiable(tracks);
    if (_tracksCache.length > _maxCachedTrackPages) {
      _tracksCache.remove(_tracksCache.keys.first);
    }
  }

  @override
  Future<List<OnlineTrackDto>> getTrendingTracks({
    required TrendingTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    final country = request.countryCode ?? CountryProvider.countryCode;
    final cacheKey = (
      'trending',
      request.genre,
      request.time,
      request.offset,
      request.limit,
      request.userId,
      request.countryCode,
      country,
    );

    final cached = _readCachedTracks(cacheKey);
    if (cached != null) return cached;

    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.searchTracks,
        queryParameters: {
          'query': request.genre ?? 'Egyptian',
          'limit': request.limit,
          'offset': request.offset,
        },
        cancelToken: cancelToken,
      );

      final List<dynamic> data = response.data?['data'] as List<dynamic>? ?? [];
      final results = data
          .map((json) => OnlineTrackDto.fromJson(json as Map<String, dynamic>))
          .toList();

      if (results.isNotEmpty) {
        _cacheTracks(cacheKey, results, cancelToken);
        return results;
      }
    } catch (_) {
      if (cancelToken?.cancelError case final error?) throw error;
    }

    final response = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.trendingTracks,
      queryParameters: request.toJson(),
      cancelToken: cancelToken,
    );

    final List<dynamic> data = response.data?['data'] as List<dynamic>? ?? [];
    final results = data
        .map((json) => OnlineTrackDto.fromJson(json as Map<String, dynamic>))
        .toList();

    _cacheTracks(cacheKey, results, cancelToken);
    return results;
  }

  static final Map<String, String> _arabicSearchMap = {
    'عمرو دياب': 'Amr Diab',
    'عمرو': 'Amr Diab',
    'دياب': 'Amr Diab',
    'ويجز': 'Wegz',
    'تامر حسني': 'Tamer Hosny',
    'تامر عاشور': 'Tamer Ashour',
    'تامر': 'Tamer Hosny',
    'حماقي': 'Hamaki',
    'محمد حماقي': 'Hamaki',
    'شيرين': 'Sherine',
    'شيرين عبد الوهاب': 'Sherine',
    'كايروكي': 'Cairokee',
    'محمد منير': 'Mohamed Mounir',
    'منير': 'Mohamed Mounir',
    'احمد سعد': 'Ahmed Saad',
    'أحمد سعد': 'Ahmed Saad',
    'رامي صبري': 'Ramy Sabry',
    'مسلم': 'Muslim',
    'محمد رمضان': 'Mohamed Ramadan',
    'عمر كمال': 'Omar Kamal',
    'رضا البحراوي': 'Reda El Bahrawi',
    'محمود الليثي': 'Mahmoud El Leithy',
    'احمد شيبة': 'Ahmed Sheba',
    'حكيم': 'Hakim',
    'مروان موسى': 'Marwan Moussa',
    'عفروتو': 'Afroto',
    'شارموفرز': 'Sharmoofers',
    'دبل زوكش': 'Double Zuksh',
    'مصطفى حجاج': 'Mustafa Hagag',
    'مصطفى قمر': 'Moustafa Amar',
    'بوسي': 'Bosseya',
    'مهرجان': 'Mahraganat',
    'مهرجانات': 'Mahraganat Shaabi',
    'شعبي': 'Shaabi',
    'شعبي مصري': 'Shaabi',
    'راب': 'Rap Arabic',
    'راب مصري': 'Egyptian Rap',
    'طرب': 'Arabic Tarab',
    'طرب أصيل': 'Tarab',
    'نانسي عجرم': 'Nancy Ajram',
    'إليسا': 'Elissa',
    'أصالة': 'Assala',
    'فيروز': 'Fairouz',
    'أم كلثوم': 'Umm Kulthum',
    'عبد الحليم': 'Abdel Halim Hafez',
    'أنغام': 'Angham',
    'بهاء سلطان': 'Bahaa Sultan',
    'مروان بابلو': 'Marwan Pablo',
    'عنبة': '3enba',
    'عصام صاصا': 'Essam Sasa',
    'حمو بيكا': 'Hamo Bika',
    'حسن شاكوش': 'Hassan Shakosh',
    'مصري': 'Egyptian',
    'مصرية': 'Egyptian',
    'افراح': 'Afrah Shaabi',
    'قران': 'Quran',
    'قرآن': 'Quran',
    'القران': 'Quran',
    'القرآن': 'Quran',
    'القرآن الكريم': 'Quran',
    'تلاوات': 'Quran',
    'تلاوة': 'Quran',
    'مشاري': 'Alafasy',
    'العفاسي': 'Alafasy',
    'عبد الباسط': 'Abdul Basit',
    'الحصري': 'Hussary',
    'المنشاوي': 'Minshawi',
    'سورة': 'Surah',
  };

  static String _normalizeArabicText(String text) {
    return text
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp(r'^(عايز|عاوز|شغل|هات|اغنيه|اغاني|تراك|كليب|جديد|قديم|اسمع|استماع)\s+'), '')
        .trim();
  }

  String _resolveSearchQuery(String rawQuery) {
    final normalized = _normalizeArabicText(rawQuery);
    if (normalized.isEmpty) return rawQuery.trim();

    for (final entry in _arabicSearchMap.entries) {
      final normalizedKey = _normalizeArabicText(entry.key);
      if (normalized == normalizedKey || normalized.contains(normalizedKey)) {
        return entry.value;
      }
    }
    return normalized;
  }

  @override
  Future<List<OnlineTrackDto>> searchTracks({
    required SearchTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    final resolvedQuery = _resolveSearchQuery(request.query);
    final cacheKey = (
      'search',
      resolvedQuery,
      request.query,
      request.offset,
      request.limit,
    );

    final cached = _readCachedTracks(cacheKey);
    if (cached != null) return cached;

    final response = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.searchTracks,
      queryParameters: {
        'query': resolvedQuery,
        'limit': request.limit,
        'offset': request.offset,
      },
      cancelToken: cancelToken,
    );

    final List<dynamic> data = response.data?['data'] as List<dynamic>? ?? [];
    List<OnlineTrackDto> results = data
        .map((json) => OnlineTrackDto.fromJson(json as Map<String, dynamic>))
        .toList();

    if (results.isEmpty && resolvedQuery != request.query) {
      if (cancelToken?.cancelError case final error?) throw error;
      final fallbackResponse = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.searchTracks,
        queryParameters: {
          'query': request.query,
          'limit': request.limit,
          'offset': request.offset,
        },
        cancelToken: cancelToken,
      );
      final List<dynamic> fallbackData = fallbackResponse.data?['data'] as List<dynamic>? ?? [];
      results = fallbackData
          .map((json) => OnlineTrackDto.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    _cacheTracks(cacheKey, results, cancelToken);
    return results;
  }

  @override
  Future<List<OnlineTrackDto>> getLatestTracks({
    required LatestTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    final cacheKey = ('latest', jsonEncode(request.toJson()));
    final cached = _readCachedTracks(cacheKey);
    if (cached != null) return cached;

    final response = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.trendingTracks,
      queryParameters: request.toJson(),
      cancelToken: cancelToken,
    );

    final List<dynamic> data = response.data?['data'] as List<dynamic>? ?? [];
    final results = data
        .map((json) => OnlineTrackDto.fromJson(json as Map<String, dynamic>))
        .toList();

    _cacheTracks(cacheKey, results, cancelToken);
    return results;
  }

  @override
  Future<List<OnlineTrackDto>> getRecommendedTracks({
    required RecommendedTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    final cacheKey = ('recommended', jsonEncode(request.toJson()));
    final cached = _readCachedTracks(cacheKey);
    if (cached != null) return cached;

    final response = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.recommendedTracks,
      queryParameters: request.toJson(),
      cancelToken: cancelToken,
    );

    final List<dynamic> data = response.data?['data'] as List<dynamic>? ?? [];
    final results = data
        .map((json) => OnlineTrackDto.fromJson(json as Map<String, dynamic>))
        .toList();

    _cacheTracks(cacheKey, results, cancelToken);
    return results;
  }

  @override
  Future<List<OnlineTrackDto>> getFeelingLuckyTracks({
    required FeelingLuckyTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    final response = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.trendingTracks,
      queryParameters: request.toJson(),
      cancelToken: cancelToken,
    );

    final List<dynamic> data = response.data?['data'] as List<dynamic>? ?? [];
    return data
        .map((json) => OnlineTrackDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<OnlineUserDto>> getTrendingArtists({
    int limit = 10,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.searchUsers,
        queryParameters: {'query': 'Shaabi Wegz Hamaki', 'limit': limit},
        cancelToken: cancelToken,
      );

      final List<dynamic> data = response.data?['data'] as List<dynamic>? ?? [];
      if (data.isNotEmpty) {
        return data
            .map((json) => OnlineUserDto.fromJson(json: json as Map<String, dynamic>))
            .toList();
      }
    } catch (e, stackTrace) {
      debugPrint('OnlineAudioRemoteDataSource: Primary user search failed: $e\n$stackTrace');
    }

    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.trendingTracks,
        queryParameters: {'time': 'week', 'limit': limit},
        cancelToken: cancelToken,
      );

      final List<dynamic> tracksData =
          response.data?['data'] as List<dynamic>? ?? [];
      final List<OnlineUserDto> extractedUsers = [];
      final Set<String> seenUserIds = {};

      for (final trackJson in tracksData) {
        if (trackJson is Map<String, dynamic>) {
          final userJson = trackJson['user'] as Map<String, dynamic>?;
          if (userJson != null) {
            final userDto = OnlineUserDto.fromJson(json: userJson);
            if (userDto.id.isNotEmpty && !seenUserIds.contains(userDto.id)) {
              seenUserIds.add(userDto.id);
              extractedUsers.add(userDto);
            }
          }
        }
      }

      if (extractedUsers.isNotEmpty) {
        return extractedUsers;
      }
    } catch (e, stackTrace) {
      debugPrint('OnlineAudioRemoteDataSource: Fallback trending track extraction failed: $e\n$stackTrace');
    }

    return const [];
  }
}
