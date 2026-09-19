
sealed class SplashEvent {
  const SplashEvent();

  const factory SplashEvent.checkBoardState() = CheckBoardStateEvent;
  const factory SplashEvent.checkPermission() = CheckPermissionEvent;
}

final class CheckBoardStateEvent extends SplashEvent {
  const CheckBoardStateEvent();
}

final class CheckPermissionEvent extends SplashEvent {
  const CheckPermissionEvent();
}
