sealed class ProfileEvent {
  const ProfileEvent();

  const factory ProfileEvent.loadProfile() = LoadProfileEvent;
  const factory ProfileEvent.loadStorage({required int revision, bool force}) =
      LoadProfileStorageEvent;
  const factory ProfileEvent.updateLocalAlias({required String alias}) =
      UpdateLocalAliasEvent;
  const factory ProfileEvent.updateUserPhoto({
    String? photoPath,
    bool fromPicker,
  }) = UpdateUserPhotoEvent;
}

final class LoadProfileEvent extends ProfileEvent {
  const LoadProfileEvent();
}

final class LoadProfileStorageEvent extends ProfileEvent {
  const LoadProfileStorageEvent({required this.revision, this.force = false});

  final int revision;
  final bool force;
}

final class UpdateLocalAliasEvent extends ProfileEvent {
  const UpdateLocalAliasEvent({required this.alias});

  final String alias;
}

final class UpdateUserPhotoEvent extends ProfileEvent {
  const UpdateUserPhotoEvent({this.photoPath, this.fromPicker = false});

  final String? photoPath;
  final bool fromPicker;
}
