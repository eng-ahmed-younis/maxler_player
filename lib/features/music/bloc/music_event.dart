import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

sealed class MusicEvent {
  const MusicEvent();

  const factory MusicEvent.loadMusic() = LoadMusicEvent;
  const factory MusicEvent.filterMusic({required int filterIndex}) = FilterMusicEvent;
  const factory MusicEvent.searchMusic({required String query}) = SearchMusicEvent;
  const factory MusicEvent.sortAudioMedia({required AudioSortType sortType, required AudioSortOrder sortOrder}) = SortAudioMediaEvent;
  const factory MusicEvent.toggleGridView() = ToggleGridViewEvent;
  const factory MusicEvent.playTrack({required LocalAudioTrack track}) = PlayTrackEvent;
  const factory MusicEvent.togglePlayPause() = TogglePlayPauseEvent;
  const factory MusicEvent.audioPlaybackStateChanged({required bool isPlaying}) = AudioPlaybackStateChangedEvent;
  const factory MusicEvent.setVolume({required double volume}) = SetVolumeEvent;
}

final class LoadMusicEvent extends MusicEvent {
  const LoadMusicEvent();
}

final class FilterMusicEvent extends MusicEvent {
  final int filterIndex;
  const FilterMusicEvent({required this.filterIndex});
}

final class SearchMusicEvent extends MusicEvent {
  final String query;
  const SearchMusicEvent({required this.query});
}

final class SortAudioMediaEvent extends MusicEvent {
  final AudioSortType sortType;
  final AudioSortOrder sortOrder;
  const SortAudioMediaEvent({required this.sortType, required this.sortOrder});
}

final class ToggleGridViewEvent extends MusicEvent {
  const ToggleGridViewEvent();
}

final class PlayTrackEvent extends MusicEvent {
  final LocalAudioTrack track;
  const PlayTrackEvent({required this.track});
}

final class TogglePlayPauseEvent extends MusicEvent {
  const TogglePlayPauseEvent();
}

final class AudioPlaybackStateChangedEvent extends MusicEvent {
  final bool isPlaying;
  const AudioPlaybackStateChangedEvent({required this.isPlaying});
}

final class SetVolumeEvent extends MusicEvent {
  final double volume;
  const SetVolumeEvent({required this.volume});
}
