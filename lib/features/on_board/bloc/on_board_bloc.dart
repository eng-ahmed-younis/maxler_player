import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';

import '../../../core/utils/default_values.dart';

part 'on_board_event.dart';
part 'on_board_state.dart';

@injectable
class OnBoardBloc extends Bloc<OnBoardEvent, OnBoardState> {
  final StorageService _storageService;

  OnBoardBloc(this._storageService) : super(const OnBoardState()) {
    on<PageChangedEvent>(_onPageChanged);
    on<CompleteOnboardingEvent>(_onCompleteOnboarding);
  }

  void _onPageChanged(PageChangedEvent event, Emitter<OnBoardState> emit) {
    emit(state.copyWith(currentPage: event.pageIndex));
  }

  Future<void> _onCompleteOnboarding(
    CompleteOnboardingEvent event,
    Emitter<OnBoardState> emit,
  ) async {
    await _storageService.setHasCompletedOnboarding(true);
    emit(state.copyWith(
      effect: OnBoardEffect.navigateToHome,
      effectId: DateTime.now().millisecondsSinceEpoch,
    ));
  }
}
