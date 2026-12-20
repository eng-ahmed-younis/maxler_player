import 'package:bloc/bloc.dart';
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

  Future<void> _onFetchOnlineTracks(
    FetchOnlineTracks event,
    Emitter<OnlineMusicState> emit,
  ) async {
    emit(state.copyWith(
      status: OnlineMusicStatus.loading,
      hasReachedMax: false,
      isFetchingMore: false,
    ));

    final result = await _getTrendingTracksUseCase.execute(
      request: TrendingTracksRequest(
        limit: 20,
        offset: 0,
        time: event.time,
        genre: event.genre,
        countryCode: state.selectedRegion.countryCode,
      ),
    );

    switch (result) {
      case Success(:final data):
        emit(state.copyWith(
          status: OnlineMusicStatus.success,
          tracks: data,
          hasReachedMax: data.length < 20,
        ));
        add(const SyncActiveTrack());
      case Error(:final failure):
        emit(state.copyWith(
          status: OnlineMusicStatus.failure,
          failure: failure,
          effect: AppSideEffect.showMessage,
          effectId: DateTime.now().millisecondsSinceEpoch,
        ));
    }
  }

  Future<void> _onFetchMoreOnlineTracks(
    FetchMoreOnlineTracks event,
    Emitter<OnlineMusicState> emit,
  ) async {
    if (state.isFetchingMore || state.hasReachedMax) return;

    emit(state.copyWith(isFetchingMore: true));

    final result = await _getTrendingTracksUseCase.execute(
      request: TrendingTracksRequest(
        limit: 20,
        offset: state.tracks.length,
        genre: state.selectedRegion.searchQuery,
        countryCode: state.selectedRegion.countryCode,
      ),
    );

    switch (result) {
      case Success(:final data):
        if (data.isEmpty) {
          emit(state.copyWith(
            isFetchingMore: false,
            hasReachedMax: true,
          ));
        } else {
          final newTracks = List<OnlineTrack>.from(state.tracks)..addAll(data);
          emit(state.copyWith(
            tracks: newTracks,
            isFetchingMore: false,
            hasReachedMax: data.length < 20,
          ));
        }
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
  ) async {
    if (event.query.trim().isEmpty) {
      add(const FetchOnlineTracks());
      return;
    }

    emit(state.copyWith(
      status: OnlineMusicStatus.loading,
      searchQuery: event.query,
    ));

    final result = await _searchOnlineTracksUseCase.execute(
      request: SearchTracksRequest(query: event.query),
    );

    switch (result) {
      case Success(:final data):
        emit(state.copyWith(
          status: OnlineMusicStatus.success,
          tracks: data,
        ));
        add(const SyncActiveTrack());
      case Error(:final failure):
        emit(state.copyWith(
          status: OnlineMusicStatus.failure,
          failure: failure,
          effect: AppSideEffect.showMessage,
          effectId: DateTime.now().millisecondsSinceEpoch,
        ));
    }
  }

  void _onSelectRegionFilter(
    SelectRegionFilter event,
    Emitter<OnlineMusicState> emit,
  ) {
    emit(state.copyWith(selectedRegion: event.region));
    if (event.region == OnlineMusicRegion.all) {
      add(const FetchOnlineTracks());
    } else {
      add(SearchOnlineTracks(event.region.searchQuery));
    }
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

    emit(state.copyWith(activePlayingTrackId: track.id));

    try {
      await _audioPlayerService.playTrack(track.toLocalAudioTrack());
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      emit(state.copyWith(
        failure: failure,
        errorMessage: 'تعذّر بث المقطع الصوتي حالياً.',
        effect: AppSideEffect.showMessage,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    }
  }

  void _onSyncActiveTrack(
    SyncActiveTrack event,
    Emitter<OnlineMusicState> emit,
  ) {
    final currentLocalTrack = _audioPlayerService.currentTrack;
    if (currentLocalTrack != null && state.tracks.isNotEmpty) {
      final matchingTrack = state.tracks.cast<OnlineTrack?>().firstWhere(
        (t) => t != null && (t.title == currentLocalTrack.title || t.id.hashCode == currentLocalTrack.id),
        orElse: () => null,
      );

      if (matchingTrack != null) {
        emit(state.copyWith(activePlayingTrackId: matchingTrack.id));
      }
    }
  }
}
