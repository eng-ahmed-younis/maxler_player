import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

class HistoryState {
  final bool isLoading;
  final List<LocalAudioTrack> recentAudios;
  final List<LocalVideoFile> recentVideos;

  const HistoryState({
    this.isLoading = false,
    this.recentAudios = const [],
    this.recentVideos = const [],
  });

  HistoryState copyWith({
    bool? isLoading,
    List<LocalAudioTrack>? recentAudios,
    List<LocalVideoFile>? recentVideos,
  }) {
    return HistoryState(
      isLoading: isLoading ?? this.isLoading,
      recentAudios: recentAudios ?? this.recentAudios,
      recentVideos: recentVideos ?? this.recentVideos,
    );
  }
}
