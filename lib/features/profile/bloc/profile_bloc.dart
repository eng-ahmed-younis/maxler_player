import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:disk_space_plus/disk_space_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_video_files_use_case.dart';
import 'profile_event.dart';
import 'profile_state.dart';

@lazySingleton
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetAudioTracksUseCase _getAudioTracksUseCase;
  final GetVideoFilesUseCase _getVideoFilesUseCase;
  final StorageService _storageService;
  final DiskSpacePlus _diskSpacePlus = DiskSpacePlus();

  ProfileBloc(
    this._getAudioTracksUseCase,
    this._getVideoFilesUseCase,
    this._storageService,
  ) : super(const ProfileState()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<UpdateLocalAliasEvent>(_onUpdateLocalAlias);
    on<UpdateUserPhotoEvent>(_onUpdateUserPhoto);
    on<RescanMediaVaultEvent>(_onRescanMediaVault);
    on<ToggleBitPerfectEvent>(_onToggleBitPerfect);
  }

  Future<void> _fetchAndEmitProfile({
    required Emitter<ProfileState> emit,
    bool isRescan = false,
  }) async {
    if (isRescan) {
      emit(state.copyWith(isRescanning: true, rescanSummary: null));
    } else {
      if (state.tracksCount == 0) {
        emit(state.copyWith(isLoading: true));
      }
    }

    try {
      final savedAlias = await _storageService.getString(LocalStorageKeys.userAliasKey);
      final savedPhotoPath = await _storageService.getString(LocalStorageKeys.userPhotoPathKey);

      final results = await Future.wait([
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.execute(),
      ]);

      final tracks = results[0] as List;
      final videos = results[1] as List;

      int musicBytes = 0;
      for (final track in tracks) {
        musicBytes += (track.fileSize as int);
      }

      int videoBytes = 0;
      for (final video in videos) {
        videoBytes += (video.fileSize as int);
      }

      final musicGb = musicBytes / (1024 * 1024 * 1024);
      final videoGb = videoBytes / (1024 * 1024 * 1024);
      final scannedUsedGb = musicGb + videoGb;

      double totalSpaceGb = 128.0;
      double freeSpaceGb = 64.0;
      try {
        final totalMb = await _diskSpacePlus.getTotalDiskSpace;
        if (totalMb != null && totalMb > 0) totalSpaceGb = totalMb / 1024.0;
        final freeMb = await _diskSpacePlus.getFreeDiskSpace;
        if (freeMb != null && freeMb >= 0) freeSpaceGb = freeMb / 1024.0;
      } catch (_) {}

      final usedSpaceGb = (totalSpaceGb - freeSpaceGb) > scannedUsedGb
          ? (totalSpaceGb - freeSpaceGb)
          : (scannedUsedGb > 0 ? scannedUsedGb : 12.5);

      List<String> mountedPaths = ['/storage/emulated/0/Music'];
      try {
        final extDirs = await getExternalStorageDirectories();
        if (extDirs != null && extDirs.isNotEmpty) {
          mountedPaths = extDirs.map((d) => d.path).toList();
        } else {
          final appDir = await getApplicationDocumentsDirectory();
          mountedPaths = [appDir.path];
        }
      } catch (_) {}

      emit(
        state.copyWith(
          isLoading: false,
          isRescanning: false,
          userAlias: savedAlias ?? state.userAlias,
          userPhotoPath: () => savedPhotoPath ?? state.userPhotoPath,
          totalSpaceGb: totalSpaceGb,
          usedSpaceGb: usedSpaceGb,
          musicGb: musicGb,
          videoGb: videoGb,
          tracksCount: tracks.length,
          videosCount: videos.length,
          playlistsCount: 4,
          mountedDirectories: mountedPaths,
          rescanSummary: isRescan ? 'Scanned ${tracks.length + videos.length} files • Today' : null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, isRescanning: false));
    }
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final savedAlias = await _storageService.getString(LocalStorageKeys.userAliasKey);
    final savedPhotoPath = await _storageService.getString(LocalStorageKeys.userPhotoPathKey);
    if (savedAlias != null || savedPhotoPath != null) {
      emit(state.copyWith(
        userAlias: savedAlias ?? state.userAlias,
        userPhotoPath: () => savedPhotoPath ?? state.userPhotoPath,
      ));
    }

    if (state.tracksCount > 0 && !event.force) {
      return;
    }
    await _fetchAndEmitProfile(emit: emit, isRescan: event.force);
  }

  Future<void> _onUpdateLocalAlias(
    UpdateLocalAliasEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final trimmedAlias = event.alias.trim();
    if (trimmedAlias.isNotEmpty) {
      await _storageService.setString(LocalStorageKeys.userAliasKey, trimmedAlias);
      emit(state.copyWith(userAlias: trimmedAlias));
    }
  }

  Future<void> _onUpdateUserPhoto(
    UpdateUserPhotoEvent event,
    Emitter<ProfileState> emit,
  ) async {
    if (event.photoPath != null && event.photoPath!.isNotEmpty) {
      await _storageService.setString(LocalStorageKeys.userPhotoPathKey, event.photoPath!);
    } else {
      await _storageService.remove(LocalStorageKeys.userPhotoPathKey);
    }
    emit(state.copyWith(userPhotoPath: () => event.photoPath));
  }

  Future<void> _onRescanMediaVault(
    RescanMediaVaultEvent event,
    Emitter<ProfileState> emit,
  ) async {
    await _fetchAndEmitProfile(emit: emit, isRescan: true);
  }

  Future<void> _onToggleBitPerfect(
    ToggleBitPerfectEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(bitPerfectEnabled: event.enabled));
  }
}
