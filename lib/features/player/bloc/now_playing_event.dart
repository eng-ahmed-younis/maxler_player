import 'package:equatable/equatable.dart';

sealed class NowPlayingEvent extends Equatable {
  const NowPlayingEvent();

  @override
  List<Object?> get props => [];
}

final class CheckFavoriteEvent extends NowPlayingEvent {
  final String songId;
  const CheckFavoriteEvent({required this.songId});

  @override
  List<Object?> get props => [songId];
}

final class ToggleFavoriteEvent extends NowPlayingEvent {
  final String songId;
  final String title;
  final String artist;

  const ToggleFavoriteEvent({
    required this.songId,
    required this.title,
    required this.artist,
  });

  @override
  List<Object?> get props => [songId, title, artist];
}

final class ToggleShuffleEvent extends NowPlayingEvent {
  const ToggleShuffleEvent();
}

final class ToggleRepeatEvent extends NowPlayingEvent {
  const ToggleRepeatEvent();
}

final class SetSleepTimerEvent extends NowPlayingEvent {
  final Duration? duration;
  final String timerText;
  final bool endOfTrack;

  const SetSleepTimerEvent({
    this.duration,
    required this.timerText,
    this.endOfTrack = false,
  });

  @override
  List<Object?> get props => [duration, timerText, endOfTrack];
}
