import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

import 'hi_res_event.dart';
import 'hi_res_state.dart';

@injectable
class HiResBloc extends Bloc<HiResEvent, HiResState> {
  final GetAudioTracksUseCase _getAudioTracksUseCase;

  HiResBloc(this._getAudioTracksUseCase) : super(const HiResState()) {
    on<LoadHiResEvent>(_onLoadHiRes);
    on<SearchHiResEvent>(_onSearchHiRes);
    on<FilterByCodecEvent>(_onFilterByCodec);
  }

  Future<void> _onLoadHiRes(
    LoadHiResEvent event,
    Emitter<HiResState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final allTracks = await _getAudioTracksUseCase.execute();

      final extracted = await compute(_extractHiResTracksInIsolate, allTracks);

      final filtered = await compute(_applyHiResFiltersInIsolate, (
        tracks: extracted.hiResTracks,
        codec: state.selectedCodec,
        query: state.searchQuery,
      ));

      emit(state.copyWith(
        isLoading: false,
        hiResTracks: extracted.hiResTracks,
        filteredTracks: filtered,
        totalSizeFormatted: _formatBytes(extracted.totalBytes),
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onSearchHiRes(
    SearchHiResEvent event,
    Emitter<HiResState> emit,
  ) async {
    final filtered = await compute(_applyHiResFiltersInIsolate, (
      tracks: state.hiResTracks,
      codec: state.selectedCodec,
      query: event.query,
    ));

    emit(state.copyWith(
      searchQuery: event.query,
      filteredTracks: filtered,
    ));
  }

  Future<void> _onFilterByCodec(
    FilterByCodecEvent event,
    Emitter<HiResState> emit,
  ) async {
    final filtered = await compute(_applyHiResFiltersInIsolate, (
      tracks: state.hiResTracks,
      codec: event.codec,
      query: state.searchQuery,
    ));

    emit(state.copyWith(
      selectedCodec: event.codec,
      filteredTracks: filtered,
    ));
  }

  String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 MB';
    final mb = bytes / (1024 * 1024);
    if (mb >= 1024) {
      return '${(mb / 1024).toStringAsFixed(1)} GB';
    }
    return '${mb.toStringAsFixed(1)} MB';
  }
}

/// Top-level helper function to extract hi-res tracks and calculate total size off the main thread
({List<LocalAudioTrack> hiResTracks, int totalBytes}) _extractHiResTracksInIsolate(
  List<LocalAudioTrack> allTracks,
) {
  const losslessFormats = {
    'flac',
    'dsd',
    'dsf',
    'alac',
    'wav',
    'aiff',
    'pcm',
    'ape',
  };

  final hiRes = allTracks.where((track) {
    final fmt = track.fileFormat.toLowerCase();
    final isLosslessFmt = losslessFormats.contains(fmt);
    final isHiBitrate = (track.bitrate != null && track.bitrate! >= 900000);
    final isHiSample = (track.sampleRate != null && track.sampleRate! >= 44100);

    return isLosslessFmt || isHiBitrate || isHiSample;
  }).toList();

  int totalBytes = 0;
  for (final t in hiRes) {
    totalBytes += t.fileSize;
  }

  return (hiResTracks: hiRes, totalBytes: totalBytes);
}

/// Helper function to filter audio tracks by codec and search query in a background Isolate
List<LocalAudioTrack> _applyHiResFiltersInIsolate(({
  List<LocalAudioTrack> tracks,
  String codec,
  String query,
}) params) {
  var result = params.tracks;

  if (params.codec != 'all') {
    result = result.where((t) {
      final fmt = t.fileFormat.toLowerCase();
      if (params.codec == 'dsd') return fmt == 'dsd' || fmt == 'dsf';
      return fmt.contains(params.codec);
    }).toList();
  }

  if (params.query.isNotEmpty) {
    final q = params.query.toLowerCase();
    result = result.where((t) {
      return t.title.toLowerCase().contains(q) ||
          t.artist.toLowerCase().contains(q) ||
          t.album.toLowerCase().contains(q);
    }).toList();
  }

  return result;
}
