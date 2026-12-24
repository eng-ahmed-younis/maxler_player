part of 'home_bloc.dart';

sealed class HomeEvent {
  const HomeEvent();

  const factory HomeEvent.loadHomeMedia() = LoadHomeMediaEvent;

  const factory HomeEvent.scanDeviceStorage({
    AudioSortType? sortType,
    AudioSortOrder? sortOrder,
  }) = ScanDeviceStorageEvent;

  const factory HomeEvent.sortAudioMedia({
    required AudioSortType sortType,
    required AudioSortOrder sortOrder,
  }) = SortAudioMediaEvent;

  const factory HomeEvent.searchMedia({required String query}) = SearchHomeMediaEvent;

  const factory HomeEvent.filterByCategory({required int categoryIndex}) = FilterByCategoryEvent;

  const factory HomeEvent.playTrack({
    required LocalAudioTrack track,
    List<LocalAudioTrack>? queue,
    Duration? initialPosition,
  }) = PlayTrackEvent;

  const factory HomeEvent.togglePlayPause() = TogglePlayPauseEvent;

  const factory HomeEvent.playbackStateChanged({required bool isPlaying}) = AudioPlaybackStateChangedEvent;

  const factory HomeEvent.toggleDisplayMode() = ToggleHomeDisplayModeEvent;

  const factory HomeEvent.playNextTrack() = PlayNextTrackEvent;

  const factory HomeEvent.playPreviousTrack() = PlayPreviousTrackEvent;

  const factory HomeEvent.seekTo({required Duration position}) = SeekToTrackEvent;

  const factory HomeEvent.setVolume({required double volume}) = SetVolumeEvent;

  const factory HomeEvent.toggleGridView() = ToggleGridViewEvent;

  const factory HomeEvent.renameVideo({required LocalVideoFile video, required String newName}) = RenameVideoEvent;

  const factory HomeEvent.deleteVideo({required LocalVideoFile video}) = DeleteVideoEvent;
}

final class LoadHomeMediaEvent extends HomeEvent {
  const LoadHomeMediaEvent();
}

final class RefreshRecentMediaEvent extends HomeEvent {
  const RefreshRecentMediaEvent();
}

final class ScanDeviceStorageEvent extends HomeEvent {
  final AudioSortType? sortType;
  final AudioSortOrder? sortOrder;
  const ScanDeviceStorageEvent({this.sortType, this.sortOrder});
}

final class SortAudioMediaEvent extends HomeEvent {
  final AudioSortType sortType;
  final AudioSortOrder sortOrder;
  const SortAudioMediaEvent({required this.sortType, required this.sortOrder});
}

final class SearchHomeMediaEvent extends HomeEvent {
  final String query;
  const SearchHomeMediaEvent({required this.query});
}

final class FilterByCategoryEvent extends HomeEvent {
  final int categoryIndex;
  const FilterByCategoryEvent({required this.categoryIndex});
}

final class PlayTrackEvent extends HomeEvent {
  final LocalAudioTrack track;
  final List<LocalAudioTrack>? queue;
  final Duration? initialPosition;
  const PlayTrackEvent({required this.track, this.queue, this.initialPosition});
}

final class TogglePlayPauseEvent extends HomeEvent {
  const TogglePlayPauseEvent();
}

final class AudioPlaybackStateChangedEvent extends HomeEvent {
  final bool isPlaying;
  const AudioPlaybackStateChangedEvent({required this.isPlaying});
}

final class ToggleHomeDisplayModeEvent extends HomeEvent {
  const ToggleHomeDisplayModeEvent();
}

final class PlayNextTrackEvent extends HomeEvent {
  const PlayNextTrackEvent();
}

final class PlayPreviousTrackEvent extends HomeEvent {
  const PlayPreviousTrackEvent();
}

final class SeekToTrackEvent extends HomeEvent {
  final Duration position;
  const SeekToTrackEvent({required this.position});
}

final class SetVolumeEvent extends HomeEvent {
  final double volume;
  const SetVolumeEvent({required this.volume});
}

final class ToggleGridViewEvent extends HomeEvent {
  const ToggleGridViewEvent();
}

final class RenameVideoEvent extends HomeEvent {
  final LocalVideoFile video;
  final String newName;
  const RenameVideoEvent({required this.video, required this.newName});
}

final class DeleteVideoEvent extends HomeEvent {
  final LocalVideoFile video;
  const DeleteVideoEvent({required this.video});
}
