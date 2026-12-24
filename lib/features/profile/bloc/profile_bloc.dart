import 'dart:io';

import 'package:disk_space_plus/disk_space_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_video_files_use_case.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'profile_event.dart';
import 'profile_state.dart';

@lazySingleton
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc(
    this._getAudioTracksUseCase,
    this._getVideoFilesUseCase,
    this._storageService,
  ) : super(const ProfileState()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<LoadProfileStorageEvent>(_onLoadStorage);
    on<UpdateLocalAliasEvent>(
      _onUpdateLocalAlias,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
    on<UpdateUserPhotoEvent>(
      _onUpdateUserPhoto,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }

  final GetAudioTracksUseCase _getAudioTracksUseCase;
  final GetVideoFilesUseCase _getVideoFilesUseCase;
  final StorageService _storageService;
  final _diskSpace = DiskSpacePlus();

  bool _loadingIdentity = false;
  bool _identityLoaded = false;
  int? _storageRevision;
  int _storageRequest = 0;

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    if (_identityLoaded || _loadingIdentity) return;
    _loadingIdentity = true;
    final previous = state;

    try {
      final [alias, photo] = await Future.wait([
        _storageService.getString(LocalStorageKeys.userAliasKey),
        _storageService.getString(LocalStorageKeys.userPhotoPathKey),
      ]);
      _identityLoaded = true;
      // An edit saved while preferences were loading takes precedence.
      emit(
        state.copyWith(
          userAlias: state.userAlias == previous.userAlias ? alias : null,
          userPhotoPath: state.userPhotoPath == previous.userPhotoPath
              ? () => photo
              : null,
        ),
      );
    } on Exception {
      // Keep the default profile and retry when it is opened again.
    } finally {
      _loadingIdentity = false;
    }
  }

  Future<void> _onLoadStorage(
    LoadProfileStorageEvent event,
    Emitter<ProfileState> emit,
  ) async {
    if (_storageRevision == event.revision &&
        (state.isLoadingStorage || !event.force)) {
      return;
    }

    _storageRevision = event.revision;
    final request = ++_storageRequest;
    emit(state.copyWith(isLoadingStorage: true));

    final (disk, library) = await (_readDiskUsage(), _readLibraryUsage()).wait;
    if (request != _storageRequest) return;

    emit(
      state.copyWith(
        isLoadingStorage: false,
        diskUsage: () => disk,
        libraryUsage: () => library,
      ),
    );
  }

  Future<ProfileDiskUsage?> _readDiskUsage() async {
    try {
      final (total, free) = await (
        _diskSpace.getTotalDiskSpace,
        _diskSpace.getFreeDiskSpace,
      ).wait;
      if (total == null ||
          free == null ||
          !total.isFinite ||
          !free.isFinite ||
          total <= 0 ||
          free < 0 ||
          free > total) {
        return null;
      }
      return (totalGb: total / 1024, freeGb: free / 1024);
    } on ParallelWaitError {
      return null;
    }
  }

  Future<ProfileLibraryUsage?> _readLibraryUsage() async {
    try {
      final (tracks, videos) = await (
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.summarizeStorage(),
      ).wait;
      final audioBytes = tracks.fold(0, (sum, track) => sum + track.fileSize);
      const bytesPerGb = 1024 * 1024 * 1024;
      return (
        audioGb: audioBytes / bytesPerGb,
        videoGb: videos.bytes / bytesPerGb,
        audioCount: tracks.length,
        videoCount: videos.count,
      );
    } on ParallelWaitError {
      return null;
    }
  }

  Future<void> _onUpdateLocalAlias(
    UpdateLocalAliasEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final alias = event.alias.trim();
    if (alias.isEmpty) return;

    try {
      await _storageService.setString(LocalStorageKeys.userAliasKey, alias);
      emit(
        state.copyWith(
          userAlias: alias,
          notice: ProfileNotice.aliasSaved,
          noticeId: state.noticeId + 1,
        ),
      );
    } on Exception {
      _reportSaveFailure(emit);
    }
  }

  Future<void> _onUpdateUserPhoto(
    UpdateUserPhotoEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final previous = state.userPhotoPath;
    var path = event.photoPath;
    File? imported;

    try {
      if (event.fromPicker && path != null) {
        final source = File(path);
        final documents = await getApplicationDocumentsDirectory();
        final directory = Directory(p.join(documents.path, 'profile_avatars'));
        await directory.create(recursive: true);
        final filename =
            '${DateTime.now().microsecondsSinceEpoch}${p.extension(path)}';
        imported = await source.copy(p.join(directory.path, filename));
        path = imported.path;
      }

      if (path == null) {
        await _storageService.remove(LocalStorageKeys.userPhotoPathKey);
      } else {
        await _storageService.setString(
          LocalStorageKeys.userPhotoPathKey,
          path,
        );
      }
    } on Exception {
      if (imported != null) await _deleteFile(imported);
      _reportSaveFailure(emit);
      return;
    }

    emit(
      state.copyWith(
        userPhotoPath: () => path,
        notice: ProfileNotice.photoSaved,
        noticeId: state.noticeId + 1,
      ),
    );

    if (previous != null &&
        previous != path &&
        !previous.startsWith('preset_')) {
      await _removePreviousPhoto(previous);
    }
  }

  Future<void> _removePreviousPhoto(String path) async {
    try {
      final documents = await getApplicationDocumentsDirectory();
      final managed = p.equals(
        p.dirname(path),
        p.join(documents.path, 'profile_avatars'),
      );
      final legacy =
          p.equals(p.dirname(path), documents.path) &&
          RegExp(r'^profile_\d+\.jpg$').hasMatch(p.basename(path));
      if (managed || legacy) await _deleteFile(File(path));
    } on Exception {
      // Cleanup can be skipped if the app's documents folder is unavailable.
    }
  }

  Future<void> _deleteFile(File file) async {
    try {
      await file.delete();
    } on FileSystemException {
      // Saving the current photo has already been handled.
    }
  }

  void _reportSaveFailure(Emitter<ProfileState> emit) {
    emit(
      state.copyWith(
        notice: ProfileNotice.saveFailed,
        noticeId: state.noticeId + 1,
      ),
    );
  }
}
