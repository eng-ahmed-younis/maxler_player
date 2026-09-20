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

  const factory HomeEvent.playNextTrack() = PlayNextTrackEvent;

  const factory HomeEvent.playPreviousTrack() = PlayPreviousTrackEvent;

  const factory HomeEvent.seekTo({required Duration position}) = SeekToTrackEvent;

  const factory HomeEvent.setVolume({required double volume}) = SetVolumeEvent;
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
