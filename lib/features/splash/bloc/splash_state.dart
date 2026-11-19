import '../../../core/utils/app_side_effect.dart';

enum SplashNavigation {
  none,
  navigateToHome,
  navigateToOnBoarding,
  navigateToPermission,
}


final class SplashState {
  final AppSideEffect effect;
  final SplashNavigation navigation;
  final int effectId;

  const SplashState({
    this.effect = AppSideEffect.none,
    this.navigation = SplashNavigation.none,
    this.effectId = 0,
  });

  SplashState copyWith({
    AppSideEffect? effect,
    SplashNavigation? navigation,
    int? effectId,
  }) {
    return SplashState(
      effect: effect ?? this.effect,
      navigation: navigation ?? this.navigation,
      effectId: effectId ?? this.effectId,
    );
  }
}
