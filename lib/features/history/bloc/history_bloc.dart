import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/usecase/clear_history_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_recent_media_use_case.dart';
import 'history_event.dart';
import 'history_state.dart';

@injectable
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final GetRecentMediaUseCase _getRecentMediaUseCase;
  final ClearHistoryUseCase _clearHistoryUseCase;

  HistoryBloc(
    this._getRecentMediaUseCase,
    this._clearHistoryUseCase,
  ) : super(const HistoryState()) {
    on<LoadHistoryEvent>(_onLoadHistory);
    on<ClearHistoryEvent>(_onClearHistory);
  }

  Future<void> _onLoadHistory(
    LoadHistoryEvent event,
    Emitter<HistoryState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final result = await _getRecentMediaUseCase.execute(limit: 25);
      emit(
        state.copyWith(
          isLoading: false,
          recentAudios: result.recentAudios,
          recentVideos: result.recentVideos,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onClearHistory(
    ClearHistoryEvent event,
    Emitter<HistoryState> emit,
  ) async {
    try {
      await _clearHistoryUseCase.execute();
    } catch (_) {}
    emit(
      state.copyWith(
        recentAudios: [],
        recentVideos: [],
      ),
    );
  }
}
