sealed class SplashEvent {
  const SplashEvent();

  const factory SplashEvent.checkBoardState() = CheckBoardStateEvent;
  const factory SplashEvent.checkPermission() = CheckPermissionEvent;
  const factory SplashEvent.preFetchData() = DataPrefetchEvent;
}

final class CheckBoardStateEvent extends SplashEvent {
  const CheckBoardStateEvent();
}

final class CheckPermissionEvent extends SplashEvent {
  const CheckPermissionEvent();
}

final class DataPrefetchEvent extends SplashEvent {
  const DataPrefetchEvent();
}
