part of 'permission_bloc.dart';

sealed class PermissionEvent {
  const PermissionEvent();

  const factory PermissionEvent.requestPermission() =
      RequestPermissionEvent;

  const factory PermissionEvent.skipPermission() =
      SkipPermissionEvent;
}

final class RequestPermissionEvent extends PermissionEvent {
  const RequestPermissionEvent();
}

final class SkipPermissionEvent extends PermissionEvent {
  const SkipPermissionEvent();
}
