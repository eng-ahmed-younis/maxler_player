import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/database/usecase/add_song_to_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/create_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/delete_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/get_all_playlists_use_case.dart';
import 'package:maxler_player/core/database/usecase/remove_song_from_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/watch_playlist_songs_use_case.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_bloc.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_event.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_state.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';

class FakeDatabaseRepository implements DatabaseRepository {
  final List<Playlist> playlists = [
    Playlist(
      id: 1,
      name: 'My Playlist',
      formatTag: 'LOCAL',
      createdAt: DateTime.now(),
    ),
  ];
  final Map<int, List<PlaylistSong>> _songsByPlaylist = {
    1: [
      const PlaylistSong(
        id: 1,
        playlistId: 1,
        songId: '101',
        title: 'Track One',
        artist: 'Artist A',
        duration: '3:45',
        path: '/path/track1.mp3',
      ),
    ],
  };

  final _songsController = StreamController<List<PlaylistSong>>.broadcast();

  @override
  Stream<List<Playlist>> watchPlaylists() async* {
    yield playlists;
  }

  @override
  Future<List<Playlist>> getAllPlaylists() async => playlists;

  @override
  Future<int> createPlaylist({
    required String name,
    String formatTag = 'LOCAL',
  }) async {
    final newId = playlists.length + 1;
    playlists.add(
      Playlist(
        id: newId,
        name: name,
        formatTag: formatTag,
        createdAt: DateTime.now(),
      ),
    );
    _songsByPlaylist[newId] = [];
    return newId;
  }

  @override
  Future<int> deletePlaylist(int playlistId) async {
    playlists.removeWhere((p) => p.id == playlistId);
    _songsByPlaylist.remove(playlistId);
    return 1;
  }

  @override
  Stream<List<PlaylistSong>> watchSongsForPlaylist(int playlistId) async* {
    yield List.from(_songsByPlaylist[playlistId] ?? []);
    await for (final list in _songsController.stream) {
      yield List.from(list);
    }
  }

  @override
  Future<int> addSongToPlaylist({
    required int playlistId,
    required String songId,
    required String title,
    String? artist,
    String? duration,
    String? path,
  }) async {
    final songs = _songsByPlaylist.putIfAbsent(playlistId, () => []);
    final newSong = PlaylistSong(
      id: songs.length + 1,
      playlistId: playlistId,
      songId: songId,
      title: title,
      artist: artist,
      duration: duration,
      path: path,
    );
    songs.add(newSong);
    _songsController.add(List.from(songs));
    return newSong.id;
  }

  @override
  Future<List<PlaylistSong>> getSongsForPlaylist(int playlistId) async {
    return List.from(_songsByPlaylist[playlistId] ?? []);
  }

  @override
  Future<int> removeSongFromPlaylist({
    required int playlistId,
    required String songId,
  }) async {
    final songs = _songsByPlaylist[playlistId] ?? [];
    songs.removeWhere((s) => s.songId == songId);
    _songsController.add(List.from(songs));
    return 1;
  }

  @override
  Stream<List<Favorite>> watchFavorites() async* {
    yield [];
  }

  @override
  Future<bool> isFavorite(String songId) async => false;

  @override
  Future<void> toggleFavorite({
    required String songId,
    required String title,
    String? artist,
    String? album,
    String? path,
    int? durationMs,
    String? albumArtUri,
  }) async {}

  @override
  Future<void> recordPlay({required String songId}) async {}

  @override
  Future<List<PlaybackStat>> getMostPlayed({int limit = 10}) async => [];

  @override
  Stream<List<PlaybackStat>> watchMostPlayed({int limit = 10}) =>
      const Stream.empty();

  @override
  Future<List<PlaybackStat>> getRecentPlayed({int limit = 10}) async => [];

  @override
  Future<void> clearHistory() async {}
}

void main() {
  test(
    'Loading playlists preserves an empty list with an old sample name',
    () async {
      final repo = FakeDatabaseRepository();
      const name = 'Late Night Chill';
      final id = await repo.createPlaylist(name: name);
      final bloc = PlaylistsBloc(
        GetAllPlaylistsUseCase(repo),
        CreatePlaylistUseCase(repo),
        DeletePlaylistUseCase(repo),
        AddSongToPlaylistUseCase(repo),
        WatchPlaylistSongsUseCase(repo),
      );
      addTearDown(bloc.close);

      final loaded = bloc.stream.firstWhere(
        (state) => state.status == PlaylistsStatus.success,
      );
      bloc.add(const LoadPlaylistsEvent());
      expect(
        (await loaded).customPlaylists.map((item) => item.id),
        contains(id),
      );
      expect(
        (await repo.getAllPlaylists()).map((item) => item.name),
        contains(name),
      );
    },
  );

  group('PlaylistDetailsBloc Regression Tests', () {
    late FakeDatabaseRepository dbRepo;
    late PlaylistDetailsBloc bloc;

    setUp(() {
      dbRepo = FakeDatabaseRepository();
      bloc = PlaylistDetailsBloc(
        WatchPlaylistSongsUseCase(dbRepo),
        GetAllPlaylistsUseCase(dbRepo),
        AddSongToPlaylistUseCase(dbRepo),
        RemoveSongFromPlaylistUseCase(dbRepo),
        DeletePlaylistUseCase(dbRepo),
      );
    });

    tearDown(() {
      bloc.close();
    });

    test(
      'LoadPlaylistDetailsEvent emits success state with playlist songs',
      () async {
        expect(bloc.state.status, PlaylistDetailsStatus.initial);

        bloc.add(
          const LoadPlaylistDetailsEvent(playlistId: 1, title: 'My Playlist'),
        );

        await expectLater(
          bloc.stream,
          emitsInOrder([
            isA<PlaylistDetailsState>()
                .having(
                  (s) => s.status,
                  'status',
                  PlaylistDetailsStatus.loading,
                )
                .having((s) => s.playlistId, 'playlistId', 1)
                .having((s) => s.title, 'title', 'My Playlist'),
            isA<PlaylistDetailsState>()
                .having(
                  (s) => s.status,
                  'status',
                  PlaylistDetailsStatus.success,
                )
                .having((s) => s.playlistId, 'playlistId', 1)
                .having((s) => s.songs.length, 'songs.length', 1)
                .having(
                  (s) => s.songs.first.title,
                  'first song title',
                  'Track One',
                ),
          ]),
        );
      },
    );

    test(
      'AddSongToPlaylistDetailsEvent persists track in DB and updates state',
      () async {
        bloc.add(
          const LoadPlaylistDetailsEvent(playlistId: 1, title: 'My Playlist'),
        );
        await bloc.stream.firstWhere(
          (s) => s.status == PlaylistDetailsStatus.success,
        );

        const newTrack = LocalAudioTrack(
          id: 202,
          title: 'Track Two',
          artist: 'Artist B',
          album: 'Album B',
          durationMs: 200000,
          path: '/path/track2.mp3',
          fileSize: 5000000,
          fileFormat: 'mp3',
        );

        bloc.add(const AddSongToPlaylistDetailsEvent(track: newTrack));

        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<PlaylistDetailsState>()
                .having((s) => s.songs.length, 'songs.length', 2)
                .having(
                  (s) => s.songs.any((song) => song.title == 'Track Two'),
                  'contains new track',
                  true,
                ),
          ),
        );

        final dbSongs = await dbRepo.getSongsForPlaylist(1);
        expect(dbSongs.length, 2);
        expect(dbSongs.any((s) => s.title == 'Track Two'), true);
      },
    );

    test('RemoveSongFromPlaylistDetailsEvent removes track from DB and updates state', () async {
      bloc.add(
        const LoadPlaylistDetailsEvent(playlistId: 1, title: 'My Playlist'),
      );
      await bloc.stream.firstWhere(
        (s) => s.status == PlaylistDetailsStatus.success,
      );

      final songToRemove = bloc.state.songs.first;
      bloc.add(RemoveSongFromPlaylistDetailsEvent(song: songToRemove));

      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<PlaylistDetailsState>().having(
            (s) => s.songs.length,
            'songs.length',
            0,
          ),
        ),
      );

      final dbSongs = await dbRepo.getSongsForPlaylist(1);
      expect(dbSongs.isEmpty, true);
    });
  });
}
