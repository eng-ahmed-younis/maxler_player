typedef ProfileDiskUsage = ({double totalGb, double freeGb});
typedef ProfileLibraryUsage = ({
  double audioGb,
  double videoGb,
  int audioCount,
  int videoCount,
});

enum ProfileNotice { aliasSaved, photoSaved, saveFailed }

class ProfileState {
  const ProfileState({
    this.userAlias = '',
    this.userPhotoPath,
    this.isLoadingStorage = true,
    this.diskUsage,
    this.libraryUsage,
    this.notice,
    this.noticeId = 0,
  });

  final String userAlias;
  final String? userPhotoPath;
  final bool isLoadingStorage;
  final ProfileDiskUsage? diskUsage;
  final ProfileLibraryUsage? libraryUsage;
  final ProfileNotice? notice;
  final int noticeId;

  ProfileState copyWith({
    String? userAlias,
    String? Function()? userPhotoPath,
    bool? isLoadingStorage,
    ProfileDiskUsage? Function()? diskUsage,
    ProfileLibraryUsage? Function()? libraryUsage,
    ProfileNotice? notice,
    int? noticeId,
  }) {
    return ProfileState(
      userAlias: userAlias ?? this.userAlias,
      userPhotoPath: userPhotoPath == null
          ? this.userPhotoPath
          : userPhotoPath(),
      isLoadingStorage: isLoadingStorage ?? this.isLoadingStorage,
      diskUsage: diskUsage == null ? this.diskUsage : diskUsage(),
      libraryUsage: libraryUsage == null ? this.libraryUsage : libraryUsage(),
      notice: notice ?? this.notice,
      noticeId: noticeId ?? this.noticeId,
    );
  }
}
