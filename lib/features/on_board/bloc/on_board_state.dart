part of 'on_board_bloc.dart';

enum OnBoardNavigation { none, navigateToHome , navigateToPermission}

final class OnBoardState {
  const OnBoardState({
    this.currentPage = DefaultValues.integer,
    this.effect = AppSideEffect.none,
    this.navigation = OnBoardNavigation.none,
    this.effectId = DefaultValues.integer,
  });

  final int currentPage;
  final AppSideEffect effect;
  final OnBoardNavigation navigation;
  final int effectId;

  OnBoardState copyWith({
    int? currentPage,
    AppSideEffect? effect,
    OnBoardNavigation? navigation,
    int? effectId,
  }) {
    return OnBoardState(
      currentPage: currentPage ?? this.currentPage,
      effect: effect ?? this.effect,
      navigation: navigation ?? this.navigation,
      effectId: effectId ?? this.effectId,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnBoardState &&
          runtimeType == other.runtimeType &&
          currentPage == other.currentPage &&
          effect == other.effect &&
          navigation == other.navigation &&
          effectId == other.effectId;

  @override
  int get hashCode => Object.hash(
        currentPage,
        effect,
        navigation,
        effectId,
      );
}
