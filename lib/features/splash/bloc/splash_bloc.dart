import 'package:bloc/bloc.dart';
import 'package:maxler_player/features/splash/bloc/splash_event.dart';
import 'package:maxler_player/features/splash/bloc/splash_state.dart';

import '../../../core/service/storage/storage_service.dart';
import '../../../core/utils/app_side_effect.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final StorageService _storageService;

  SplashBloc({required this._storageService}) : super(const SplashState()) {
    on<CheckBoardStateEvent>(_checkBoardState);
  //  on<CheckPermissionEvent>(_checkPermission);
  }

  Future<void> _checkBoardState(
    CheckBoardStateEvent event,
    Emitter<SplashState> emit,
  ) async {
    bool isCompleted = await _storageService.getHasCompletedOnboarding();
    if (isCompleted) {
      state.copyWith(
        effectId: state.effectId + 1,
        effect: AppSideEffect.navigate,
        navigation: SplashNavigation.navigateToHome,
      );
    } else {
      state.copyWith(
        effectId: state.effectId + 1,
        effect: AppSideEffect.navigate,
        navigation: SplashNavigation.navigateToOnBoarding,
      );
    }
  }


}
