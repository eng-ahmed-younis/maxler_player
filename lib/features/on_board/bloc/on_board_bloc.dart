import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/core/service/permission/api/permission_manager.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import '../../../core/utils/default_values.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';


part 'on_board_event.dart';
part 'on_board_state.dart';

@injectable
class OnBoardBloc extends Bloc<OnBoardEvent, OnBoardState> {
  final StorageService _storageService;
  final PermissionManager _permissionManager;

  // forwarding constructor
  OnBoardBloc(this._storageService, this._permissionManager) : super(const OnBoardState()) {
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
    bool hasMediaPermission = await _permissionManager.hasMediaPermissions();
    if (hasMediaPermission) {
      emit(state.copyWith(
        effect: AppSideEffect.navigate,
        navigation: OnBoardNavigation.navigateToHome,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    }else{
      emit(state.copyWith(
        effect: AppSideEffect.navigate,
        navigation: OnBoardNavigation.navigateToPermission,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    }

  }
}
