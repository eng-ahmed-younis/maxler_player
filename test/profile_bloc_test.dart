import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_video_files_use_case.dart';
import 'package:maxler_player/features/profile/bloc/profile_bloc.dart';
import 'package:maxler_player/features/profile/bloc/profile_event.dart';
import 'package:maxler_player/features/profile/bloc/profile_state.dart';
import 'package:mocktail/mocktail.dart';

class _AudioTracks extends Mock implements GetAudioTracksUseCase {}

class _VideoFiles extends Mock implements GetVideoFilesUseCase {}

class _Storage extends Mock implements StorageService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _AudioTracks audio;
  late _VideoFiles video;
  late _Storage storage;
  late ProfileBloc bloc;

  setUp(() {
    audio = _AudioTracks();
    video = _VideoFiles();
    storage = _Storage();
    bloc = ProfileBloc(audio, video, storage);
    addTearDown(bloc.close);
  });

  test('identity loads without scanning the media library', () async {
    when(() => storage.getString(LocalStorageKeys.userAliasKey))
        .thenAnswer((_) async => 'Max');
    when(() => storage.getString(LocalStorageKeys.userPhotoPathKey))
        .thenAnswer((_) async => 'preset_vinyl');

    final loaded = bloc.stream.first;
    bloc.add(const ProfileEvent.loadProfile());

    final state = await loaded;
    expect(state.userAlias, 'Max');
    expect(state.userPhotoPath, 'preset_vinyl');
    verifyNever(audio.execute);
    verifyNever(video.summarizeStorage);
  });

  test('an empty library is reused until its revision changes', () async {
    when(audio.execute).thenAnswer((_) async => []);
    when(video.summarizeStorage).thenAnswer((_) async => (count: 0, bytes: 0));

    final loaded = bloc.stream.firstWhere((state) => !state.isLoadingStorage);
    bloc.add(const ProfileEvent.loadStorage(revision: 0));
    final state = await loaded;
    expect(state.libraryUsage?.videoCount, 0);
    expect(state.libraryUsage?.audioCount, 0);
    expect(state.diskUsage, isNull);

    final refreshed = bloc.stream.firstWhere(
      (state) => !state.isLoadingStorage,
    );
    bloc.add(const ProfileEvent.loadStorage(revision: 0));
    bloc.add(const ProfileEvent.loadStorage(revision: 1));
    await refreshed;

    verify(audio.execute).called(2);
    verify(video.summarizeStorage).called(2);
  });

  test('a failed alias save preserves the current identity', () async {
    when(() => storage.setString(LocalStorageKeys.userAliasKey, 'Max'))
        .thenThrow(Exception('write failed'));

    final result = bloc.stream.first;
    bloc.add(const ProfileEvent.updateLocalAlias(alias: ' Max '));

    final state = await result;
    expect(state.notice, ProfileNotice.saveFailed);
    expect(state.userAlias, isEmpty);
  });
}
