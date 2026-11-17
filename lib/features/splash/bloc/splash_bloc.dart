import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_recent_media_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_video_files_use_case.dart';
import 'package:maxler_player/features/splash/bloc/splash_event.dart';
import 'package:maxler_player/features/splash/bloc/splash_state.dart';

// factory instance
@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final StorageService _storageService;
  final GetAudioTracksUseCase _getAudioTracksUseCase;
  final GetVideoFilesUseCase _getVideoFilesUseCase;
  final GetRecentMediaUseCase _getRecentMediaUseCase;

  SplashBloc(
    this._storageService,
    this._getAudioTracksUseCase,
    this._getVideoFilesUseCase,
    this._getRecentMediaUseCase,
  ) : super(const SplashState()) {
    on<CheckBoardStateEvent>(_checkBoardState);
    on<CheckPermissionEvent>(_checkPermission);
    on<DataPrefetchEvent>(_onDataPrefetch);
  }

  Future<void> _onDataPrefetch(
    DataPrefetchEvent event,
    Emitter<SplashState> emit,
  ) async {
    try {
      // Warm up and prefetch media data concurrently in the background

      // Sequential awaits: wait for each task before starting the next.
      // await Future.wait(...): start all tasks without waiting between them,
      // then wait for them all to finish without blocking the UI.
      await Future.wait([
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.execute(),
        _getRecentMediaUseCase.execute(limit: 10),
      ]);
    } catch (_) {
      // Fail-safe catch so prefetching errors never block splash or navigation
    }
  }

  Future<void> _checkBoardState(
    CheckBoardStateEvent event,
    Emitter<SplashState> emit,
  ) async {
    // Check if onboarding has been completed first time is false
    final isCompleted = await _storageService.getHasCompletedOnboarding();

    if (isCompleted) {
      final isGranted =
          await _storageService.getBool(LocalStorageKeys.permissionsKey) ??
          false;
      if (isGranted) {
        emit(
          state.copyWith(
            effectId: DateTime.now().millisecondsSinceEpoch,
            effect: AppSideEffect.navigate,
            navigation: SplashNavigation.navigateToHome,
          ),
        );
      } else {
        emit(
          state.copyWith(
            effectId: DateTime.now().millisecondsSinceEpoch,
            effect: AppSideEffect.navigate,
            navigation: SplashNavigation.navigateToPermission,
          ),
        );
      }
    } else {
      //  First time -> Navigate to OnboardingScreen (Page 1)
      emit(
        state.copyWith(
          effectId: DateTime.now().millisecondsSinceEpoch,
          effect: AppSideEffect.navigate,
          navigation: SplashNavigation.navigateToOnBoarding,
        ),
      );
    }
  }

  Future<void> _checkPermission(
    CheckPermissionEvent event,
    Emitter<SplashState> emit,
  ) async {
    final isGranted =
        await _storageService.getBool(LocalStorageKeys.permissionsKey) ?? false;
    if (isGranted) {
      emit(
        state.copyWith(
          effectId: DateTime.now().millisecondsSinceEpoch,
          effect: AppSideEffect.navigate,
          navigation: SplashNavigation.navigateToHome,
        ),
      );
    } else {
      emit(
        state.copyWith(
          effectId: DateTime.now().millisecondsSinceEpoch,
          effect: AppSideEffect.navigate,
          navigation: SplashNavigation.navigateToPermission,
        ),
      );
    }
  }
}
