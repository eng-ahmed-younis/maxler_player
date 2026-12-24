import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/online_media/online_music_region.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/network/network.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/search_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/trending_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/usecase/get_trending_artists_use_case.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/usecase/get_trending_tracks_use_case.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/usecase/search_online_tracks_use_case.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_state.dart';

extension _OnlineTrackToLocalTrack on OnlineTrack {
  LocalAudioTrack toLocalAudioTrack() {
    return LocalAudioTrack(
      id: id.hashCode,
      title: title,
      artist: artistName,
      album: genre ?? 'Online Music',
      durationMs: durationMs,
      path: streamUrl,
      fileSize: 0,
      fileFormat: 'mp3',
      albumArtUri: artworkUrl,
    );
  }
}

@injectable
class OnlineMusicBloc extends Bloc<OnlineMusicEvent, OnlineMusicState> {
  final GetTrendingTracksUseCase _getTrendingTracksUseCase;
  final GetTrendingArtistsUseCase _getTrendingArtistsUseCase;
  final SearchOnlineTracksUseCase _searchOnlineTracksUseCase;
  final AudioPlayerService _audioPlayerService;

  static const _trendingPageSize = 20;
  static const _searchPageSize = 10;

  CancelToken? _tracksToken;
  FetchOnlineTracks _trendingFilter = const FetchOnlineTracks();

  OnlineMusicBloc(
    this._getTrendingTracksUseCase,
    this._getTrendingArtistsUseCase,
    this._searchOnlineTracksUseCase,
    this._audioPlayerService,
  ) : super(const OnlineMusicState()) {
    on<FetchOnlineTracks>(_onFetchOnlineTracks);
    on<FetchTrendingArtists>(_onFetchTrendingArtists);
    on<SearchOnlineTracks>(_onSearchOnlineTracks);
    on<SelectRegionFilter>(_onSelectRegionFilter);
    on<PlayOnlineTrack>(_onPlayOnlineTrack);
    on<SyncActiveTrack>(_onSyncActiveTrack);
    on<FetchMoreOnlineTracks>(_onFetchMoreOnlineTracks);

    // Initial data load
    add(const FetchTrendingArtists());
    add(const FetchOnlineTracks());
  }

  @override
  Future<void> close() {
    _tracksToken?.cancel();
    return super.close();
  }

  Future<void> _onFetchOnlineTracks(
    FetchOnlineTracks event,
    Emitter<OnlineMusicState> emit,
  ) {
    _trendingFilter = event;
    return _loadFirstPage(emit, region: state.selectedRegion, query: '');
  }

  Future<Result<List<OnlineTrack>>> _fetchTracks({
    required String query,
    required OnlineMusicRegion region,
    required int offset,
    required CancelToken token,
  }) {
    if (query.isNotEmpty) {
      return _searchOnlineTracksUseCase.execute(
        request: SearchTracksRequest(
          query: query,
          limit: _searchPageSize,
          offset: offset,
        ),
        cancelToken: token,
      );
    }

    return _getTrendingTracksUseCase.execute(
      request: TrendingTracksRequest(
        limit: _trendingPageSize,
        offset: offset,
        time: _trendingFilter.time,
        genre: _trendingFilter.genre,
        countryCode: region.countryCode,
      ),
      cancelToken: token,
    );
  }

  int _pageSize(String query) =>
      query.isEmpty ? _trendingPageSize : _searchPageSize;

  Future<void> _loadFirstPage(
    Emitter<OnlineMusicState> emit, {
    required OnlineMusicRegion region,
    required String query,
    bool debounce = false,
  }) async {
    // All track requests for the current results share a cancellation token.
    // Changing the query or region also invalidates a pending next page.
    _tracksToken?.cancel();
    final token = CancelToken();
    _tracksToken = token;
    emit(
      state.copyWith(
        selectedRegion: region,
        searchQuery: query,
        status: OnlineMusicStatus.loading,
        hasReachedMax: false,
        isFetchingMore: false,
      ),
    );

    if (debounce) {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (token.isCancelled || emit.isDone) return;
    }

    final result = await _fetchTracks(
      query: query,
      region: region,
      offset: 0,
      token: token,
    );
    // A cached or already-completed response can beat transport cancellation.
    if (token.isCancelled || emit.isDone) return;

    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(
            status: OnlineMusicStatus.success,
            tracks: data,
            hasReachedMax: data.length < _pageSize(query),
          ),
        );
        add(const SyncActiveTrack());
      case Error(:final failure):
        emit(
          state.copyWith(
            status: OnlineMusicStatus.failure,
            failure: failure,
            effect: AppSideEffect.showMessage,
            effectId: DateTime.now().millisecondsSinceEpoch,
          ),
        );
    }
  }

  Future<void> _onFetchMoreOnlineTracks(
    FetchMoreOnlineTracks event,
    Emitter<OnlineMusicState> emit,
  ) async {
    final token = _tracksToken;
    if (token == null ||
        state.status != OnlineMusicStatus.success ||
        state.isFetchingMore ||
        state.hasReachedMax) {
      return;
    }

    final query = state.searchQuery;
    emit(state.copyWith(isFetchingMore: true));
    final result = await _fetchTracks(
      query: query,
      region: state.selectedRegion,
      offset: state.tracks.length,
      token: token,
    );
    if (token.isCancelled || emit.isDone) return;

    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(
            tracks: [...state.tracks, ...data],
            isFetchingMore: false,
            hasReachedMax: data.length < _pageSize(query),
          ),
        );
      case Error():
        emit(state.copyWith(isFetchingMore: false));
    }
  }

  Future<void> _onFetchTrendingArtists(
    FetchTrendingArtists event,
    Emitter<OnlineMusicState> emit,
  ) async {
    final result = await _getTrendingArtistsUseCase.execute(limit: event.limit);
    if (result case Success(:final data)) {
      if (data.isNotEmpty) {
        emit(state.copyWith(artists: data));
      }
    }
  }

  Future<void> _onSearchOnlineTracks(
    SearchOnlineTracks event,
    Emitter<OnlineMusicState> emit,
  ) {
    final query = event.query.trim();
    final region = state.selectedRegion;
    return _loadFirstPage(
      emit,
      region: region,
      query: query.isEmpty && region != OnlineMusicRegion.all
          ? region.searchQuery
          : query,
      debounce: event.debounce && query.isNotEmpty,
    );
  }

  Future<void> _onSelectRegionFilter(
    SelectRegionFilter event,
    Emitter<OnlineMusicState> emit,
  ) {
    return _loadFirstPage(
      emit,
      region: event.region,
      query: event.region == OnlineMusicRegion.all
          ? ''
          : event.region.searchQuery,
    );
  }

  Future<void> _onPlayOnlineTrack(
    PlayOnlineTrack event,
    Emitter<OnlineMusicState> emit,
  ) async {
    if (state.tracks.isEmpty) return;

    final track = state.tracks.firstWhere(
      (t) => t.id == event.trackId,
      orElse: () => state.tracks.first,
    );

    try {
      final queue = state.tracks.map((item) => item.toLocalAudioTrack()).toList();
      await _audioPlayerService.playTrack(track.toLocalAudioTrack(), queue: queue);
      emit(state.copyWith(activePlayingTrackId: track.id));
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      emit(
        state.copyWith(
          failure: failure,
          errorMessage: 'تعذّر بث المقطع الصوتي حالياً.',
          effect: AppSideEffect.showMessage,
          effectId: DateTime.now().millisecondsSinceEpoch,
        ),
      );
    }
  }

  void _onSyncActiveTrack(
    SyncActiveTrack event,
    Emitter<OnlineMusicState> emit,
  ) {
    final currentLocalTrack = _audioPlayerService.currentTrack;
    if (currentLocalTrack != null && state.tracks.isNotEmpty) {
      final matchingTrack = state.tracks.cast<OnlineTrack?>().firstWhere(
        (t) =>
            t != null &&
            (t.title == currentLocalTrack.title ||
                t.id.hashCode == currentLocalTrack.id),
        orElse: () => null,
      );

      if (matchingTrack != null) {
        emit(state.copyWith(activePlayingTrackId: matchingTrack.id));
      }
    }
  }
}
