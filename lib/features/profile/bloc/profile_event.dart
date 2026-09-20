abstract class ProfileEvent {
  const ProfileEvent();

  const factory ProfileEvent.loadProfile({bool force}) = LoadProfileEvent;
  const factory ProfileEvent.updateLocalAlias({required String alias}) = UpdateLocalAliasEvent;
  const factory ProfileEvent.updateUserPhoto({String? photoPath}) = UpdateUserPhotoEvent;
  const factory ProfileEvent.rescanMediaVault() = RescanMediaVaultEvent;
  const factory ProfileEvent.toggleBitPerfect({required bool enabled}) = ToggleBitPerfectEvent;
}

class LoadProfileEvent extends ProfileEvent {
  final bool force;
  const LoadProfileEvent({this.force = false});
}

class UpdateLocalAliasEvent extends ProfileEvent {
  final String alias;
  const UpdateLocalAliasEvent({required this.alias});
}

class UpdateUserPhotoEvent extends ProfileEvent {
  final String? photoPath;
  const UpdateUserPhotoEvent({this.photoPath});
}

class RescanMediaVaultEvent extends ProfileEvent {
  const RescanMediaVaultEvent();
}

class ToggleBitPerfectEvent extends ProfileEvent {
  final bool enabled;
  const ToggleBitPerfectEvent({required this.enabled});
}
