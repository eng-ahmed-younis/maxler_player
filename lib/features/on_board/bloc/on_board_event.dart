part of 'on_board_bloc.dart';

sealed class OnBoardEvent {
  const OnBoardEvent();

  const factory OnBoardEvent.pageChanged({required int pageIndex}) =
      PageChangedEvent;

  const factory OnBoardEvent.completeOnboarding() = CompleteOnboardingEvent;
}

final class PageChangedEvent extends OnBoardEvent {
  const PageChangedEvent({required this.pageIndex});

  final int pageIndex;
}

final class CompleteOnboardingEvent extends OnBoardEvent {
  const CompleteOnboardingEvent();
}
