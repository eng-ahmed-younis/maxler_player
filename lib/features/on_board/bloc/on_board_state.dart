part of 'on_board_bloc.dart';

enum OnBoardEffect { none, navigateToHome }

final class OnBoardState {
  const OnBoardState({
    this.currentPage = DefaultValues.integer,
    this.effect = OnBoardEffect.none,
    this.effectId = DefaultValues.integer,
  });

  final int currentPage;
  final OnBoardEffect effect;
  final int effectId;

  OnBoardState copyWith({
    int? currentPage,
    OnBoardEffect? effect,
    int? effectId,
  }) {
    return OnBoardState(
      currentPage: currentPage ?? this.currentPage,
      effect: effect ?? this.effect,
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
          effectId == other.effectId;

  @override
  int get hashCode => Object.hash(
        currentPage,
        effect,
        effectId,
      );
}
