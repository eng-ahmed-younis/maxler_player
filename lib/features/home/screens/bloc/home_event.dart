part of 'home_bloc.dart';

sealed class HomeEvent {
  const HomeEvent();

  const factory HomeEvent.loadHomeMedia() = LoadHomeMediaEvent;

  const factory HomeEvent.scanDeviceStorage() = ScanDeviceStorageEvent;

  const factory HomeEvent.searchMedia({required String query}) = SearchHomeMediaEvent;

  const factory HomeEvent.playTrack({required LocalAudioTrack track}) = PlayTrackEvent;

  const factory HomeEvent.togglePlayPause() = TogglePlayPauseEvent;

  const factory HomeEvent.playbackStateChanged({required bool isPlaying}) = AudioPlaybackStateChangedEvent;

  const factory HomeEvent.toggleDisplayMode() = ToggleHomeDisplayModeEvent;
}

final class LoadHomeMediaEvent extends HomeEvent {
  const LoadHomeMediaEvent();
}

final class ScanDeviceStorageEvent extends HomeEvent {
  const ScanDeviceStorageEvent();
}

final class SearchHomeMediaEvent extends HomeEvent {
  final String query;
  const SearchHomeMediaEvent({required this.query});
}

final class PlayTrackEvent extends HomeEvent {
  final LocalAudioTrack track;
  const PlayTrackEvent({required this.track});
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
