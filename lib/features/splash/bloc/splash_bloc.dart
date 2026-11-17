import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/features/splash/bloc/splash_event.dart';
import 'package:maxler_player/features/splash/bloc/splash_state.dart';

@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final StorageService _storageService;

  SplashBloc(this._storageService) : super(const SplashState()) {
    on<CheckBoardStateEvent>(_checkBoardState);
    on<CheckPermissionEvent>(_checkPermission);
  }

  Future<void> _checkBoardState(
    CheckBoardStateEvent event,
    Emitter<SplashState> emit,
  ) async {
    final isCompleted = await _storageService.getHasCompletedOnboarding();
    if (isCompleted) {
      final isGranted = await _storageService.getBool(LocalStorageKeys.permissionsKey) ?? false;
      if (isGranted) {
        emit(state.copyWith(
          effectId: DateTime.now().millisecondsSinceEpoch,
          effect: AppSideEffect.navigate,
          navigation: SplashNavigation.navigateToHome,
        ));
      } else {
        emit(state.copyWith(
          effectId: DateTime.now().millisecondsSinceEpoch,
          effect: AppSideEffect.navigate,
          navigation: SplashNavigation.navigateToPermission,
        ));
      }
    } else {
      emit(state.copyWith(
        effectId: DateTime.now().millisecondsSinceEpoch,
        effect: AppSideEffect.navigate,
        navigation: SplashNavigation.navigateToOnBoarding,
      ));
    }
  }

  Future<void> _checkPermission(
    CheckPermissionEvent event,
    Emitter<SplashState> emit,
  ) async {
    final isGranted = await _storageService.getBool(LocalStorageKeys.permissionsKey) ?? false;
    if (isGranted) {
      emit(state.copyWith(
        effectId: DateTime.now().millisecondsSinceEpoch,
        effect: AppSideEffect.navigate,
        navigation: SplashNavigation.navigateToHome,
      ));
    } else {
      emit(state.copyWith(
        effectId: DateTime.now().millisecondsSinceEpoch,
        effect: AppSideEffect.navigate,
        navigation: SplashNavigation.navigateToPermission,
      ));
    }
  }

  
}
