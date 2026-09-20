class ProfileState {
  final bool isLoading;
  final String userAlias;
  final String? userPhotoPath;
  final double totalSpaceGb;
  final double usedSpaceGb;
  final double musicGb;
  final double videoGb;
  final int tracksCount;
  final int videosCount;
  final int playlistsCount;
  final bool bitPerfectEnabled;
  final bool isRescanning;
  final String? rescanSummary;
  final List<String> mountedDirectories;

  const ProfileState({
    this.isLoading = false,
    this.userAlias = 'Alex (Local User)',
    this.userPhotoPath,
    this.totalSpaceGb = 128.0,
    this.usedSpaceGb = 12.5,
    this.musicGb = 0.0,
    this.videoGb = 0.0,
    this.tracksCount = 0,
    this.videosCount = 0,
    this.playlistsCount = 0,
    this.bitPerfectEnabled = true,
    this.isRescanning = false,
    this.rescanSummary,
    this.mountedDirectories = const [],
  });

  ProfileState copyWith({
    bool? isLoading,
    String? userAlias,
    String? Function()? userPhotoPath,
    double? totalSpaceGb,
    double? usedSpaceGb,
    double? musicGb,
    double? videoGb,
    int? tracksCount,
    int? videosCount,
    int? playlistsCount,
    bool? bitPerfectEnabled,
    bool? isRescanning,
    String? rescanSummary,
    List<String>? mountedDirectories,
  }) {
    return ProfileState(
      isLoading: isLoading ?? this.isLoading,
      userAlias: userAlias ?? this.userAlias,
      userPhotoPath: userPhotoPath != null ? userPhotoPath() : this.userPhotoPath,
      totalSpaceGb: totalSpaceGb ?? this.totalSpaceGb,
      usedSpaceGb: usedSpaceGb ?? this.usedSpaceGb,
      musicGb: musicGb ?? this.musicGb,
      videoGb: videoGb ?? this.videoGb,
      tracksCount: tracksCount ?? this.tracksCount,
      videosCount: videosCount ?? this.videosCount,
      playlistsCount: playlistsCount ?? this.playlistsCount,
      bitPerfectEnabled: bitPerfectEnabled ?? this.bitPerfectEnabled,
      isRescanning: isRescanning ?? this.isRescanning,
      rescanSummary: rescanSummary,
      mountedDirectories: mountedDirectories ?? this.mountedDirectories,
    );
  }
}
