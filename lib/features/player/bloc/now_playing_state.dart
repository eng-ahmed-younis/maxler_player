import 'package:equatable/equatable.dart';

class NowPlayingState extends Equatable {
  final bool isShuffle;
  final bool isRepeat;
  final bool isFavorite;
  final String sleepTimerText;
  final String? lastCheckedSongId;
  final String? snackBarMessage;
  final int effectId;

  const NowPlayingState({
    this.isShuffle = false,
    this.isRepeat = false,
    this.isFavorite = false,
    this.sleepTimerText = '30 min',
    this.lastCheckedSongId,
    this.snackBarMessage,
    this.effectId = 0,
  });

  NowPlayingState copyWith({
    bool? isShuffle,
    bool? isRepeat,
    bool? isFavorite,
    String? sleepTimerText,
    String? lastCheckedSongId,
    String? snackBarMessage,
    int? effectId,
  }) {
    return NowPlayingState(
      isShuffle: isShuffle ?? this.isShuffle,
      isRepeat: isRepeat ?? this.isRepeat,
      isFavorite: isFavorite ?? this.isFavorite,
      sleepTimerText: sleepTimerText ?? this.sleepTimerText,
      lastCheckedSongId: lastCheckedSongId ?? this.lastCheckedSongId,
      snackBarMessage: snackBarMessage,
      effectId: effectId ?? this.effectId,
    );
  }

  @override
  List<Object?> get props => [
        isShuffle,
        isRepeat,
        isFavorite,
        sleepTimerText,
        lastCheckedSongId,
        snackBarMessage,
        effectId,
      ];
}
