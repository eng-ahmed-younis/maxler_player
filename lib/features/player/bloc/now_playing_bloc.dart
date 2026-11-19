import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/usecase/is_favorite_use_case.dart';
import 'package:maxler_player/core/database/usecase/toggle_favorite_use_case.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/features/player/bloc/now_playing_event.dart';
import 'package:maxler_player/features/player/bloc/now_playing_state.dart';

@injectable
class NowPlayingBloc extends Bloc<NowPlayingEvent, NowPlayingState> {
  final IsFavoriteUseCase _isFavoriteUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  final AudioPlayerService _audioPlayerService;

  NowPlayingBloc(
    this._isFavoriteUseCase,
    this._toggleFavoriteUseCase,
    this._audioPlayerService,
  ) : super(const NowPlayingState()) {
    on<CheckFavoriteEvent>(_onCheckFavorite);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<ToggleShuffleEvent>(_onToggleShuffle);
    on<ToggleRepeatEvent>(_onToggleRepeat);
    on<SetSleepTimerEvent>(_onSetSleepTimer);
  }

  Future<void> _onCheckFavorite(
    CheckFavoriteEvent event,
    Emitter<NowPlayingState> emit,
  ) async {
    if (event.songId.isEmpty || event.songId == state.lastCheckedSongId) return;
    try {
      final isFav = await _isFavoriteUseCase.execute(event.songId);
      emit(state.copyWith(
        isFavorite: isFav,
        lastCheckedSongId: event.songId,
      ));
    } catch (_) {}
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<NowPlayingState> emit,
  ) async {
    try {
      await _toggleFavoriteUseCase.execute(
        songId: event.songId,
        title: event.title,
        artist: event.artist,
      );
      final isFav = await _isFavoriteUseCase.execute(event.songId);
      emit(state.copyWith(
        isFavorite: isFav,
        snackBarMessage: isFav ? 'Added to Favorites' : 'Removed from Favorites',
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    } catch (_) {
      emit(state.copyWith(
        snackBarMessage: 'Failed to update favorite',
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    }
  }

  void _onToggleShuffle(
    ToggleShuffleEvent event,
    Emitter<NowPlayingState> emit,
  ) {
    final newShuffle = !state.isShuffle;
    emit(state.copyWith(
      isShuffle: newShuffle,
      snackBarMessage: newShuffle ? 'Shuffle On' : 'Shuffle Off',
      effectId: DateTime.now().millisecondsSinceEpoch,
    ));
  }

  void _onToggleRepeat(
    ToggleRepeatEvent event,
    Emitter<NowPlayingState> emit,
  ) {
    final newRepeat = !state.isRepeat;
    emit(state.copyWith(
      isRepeat: newRepeat,
      snackBarMessage: newRepeat ? 'Repeat All' : 'Repeat Off',
      effectId: DateTime.now().millisecondsSinceEpoch,
    ));
  }

  void _onSetSleepTimer(
    SetSleepTimerEvent event,
    Emitter<NowPlayingState> emit,
  ) {
    if (event.endOfTrack) {
      _audioPlayerService.setSleepTimer(null, endOfTrack: true);
    } else {
      _audioPlayerService.setSleepTimer(event.duration);
    }

    String message;
    if (event.duration == null && !event.endOfTrack) {
      message = 'Sleep Timer turned off';
    } else if (event.endOfTrack) {
      message = 'Sleep Timer set to end of current track';
    } else {
      message = 'Sleep Timer set to ${event.timerText}';
    }

    emit(state.copyWith(
      sleepTimerText: event.timerText,
      snackBarMessage: message,
      effectId: DateTime.now().millisecondsSinceEpoch,
    ));
  }
}
