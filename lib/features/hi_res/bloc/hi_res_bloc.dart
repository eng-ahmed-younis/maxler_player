import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

import 'hi_res_event.dart';
import 'hi_res_state.dart';

@injectable
class HiResBloc extends Bloc<HiResEvent, HiResState> {
  final GetAudioTracksUseCase _getAudioTracksUseCase;

  static const _losslessFormats = {
    'flac',
    'dsd',
    'dsf',
    'alac',
    'wav',
    'aiff',
    'pcm',
    'ape',
  };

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

      final hiRes = allTracks.where((track) {
        final fmt = track.fileFormat.toLowerCase();
        final isLosslessFmt = _losslessFormats.contains(fmt);
        final isHiBitrate = (track.bitrate != null && track.bitrate! >= 900000);
        final isHiSample = (track.sampleRate != null && track.sampleRate! >= 44100);

        return isLosslessFmt || isHiBitrate || isHiSample;
      }).toList();

      int totalBytes = 0;
      for (final t in hiRes) {
        totalBytes += t.fileSize;
      }

      final filtered = _applyFilters(
        hiRes,
        state.selectedCodec,
        state.searchQuery,
      );

      emit(state.copyWith(
        isLoading: false,
        hiResTracks: hiRes,
        filteredTracks: filtered,
        totalSizeFormatted: _formatBytes(totalBytes),
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  void _onSearchHiRes(
    SearchHiResEvent event,
    Emitter<HiResState> emit,
  ) {
    final filtered = _applyFilters(
      state.hiResTracks,
      state.selectedCodec,
      event.query,
    );

    emit(state.copyWith(
      searchQuery: event.query,
      filteredTracks: filtered,
    ));
  }

  void _onFilterByCodec(
    FilterByCodecEvent event,
    Emitter<HiResState> emit,
  ) {
    final filtered = _applyFilters(
      state.hiResTracks,
      event.codec,
      state.searchQuery,
    );

    emit(state.copyWith(
      selectedCodec: event.codec,
      filteredTracks: filtered,
    ));
  }

  List<LocalAudioTrack> _applyFilters(
    List<LocalAudioTrack> tracks,
    String codec,
    String query,
  ) {
    var result = tracks;

    if (codec != 'all') {
      result = result.where((t) {
        final fmt = t.fileFormat.toLowerCase();
        if (codec == 'dsd') return fmt == 'dsd' || fmt == 'dsf';
        return fmt.contains(codec);
      }).toList();
    }

    if (query.isNotEmpty) {
      final q = query.toLowerCase();
      result = result.where((t) {
        return t.title.toLowerCase().contains(q) ||
            t.artist.toLowerCase().contains(q) ||
            t.album.toLowerCase().contains(q);
      }).toList();
    }

    return result;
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
