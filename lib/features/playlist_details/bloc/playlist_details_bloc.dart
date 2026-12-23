import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/database/usecase/add_song_to_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/delete_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/get_all_playlists_use_case.dart';
import 'package:maxler_player/core/database/usecase/remove_song_from_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/watch_playlist_songs_use_case.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_event.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_state.dart';

@injectable
class PlaylistDetailsBloc
    extends Bloc<PlaylistDetailsEvent, PlaylistDetailsState> {
  final WatchPlaylistSongsUseCase _watchPlaylistSongsUseCase;
  final GetAllPlaylistsUseCase _getAllPlaylistsUseCase;
  final AddSongToPlaylistUseCase _addSongToPlaylistUseCase;
  final RemoveSongFromPlaylistUseCase _removeSongFromPlaylistUseCase;
  final DeletePlaylistUseCase _deletePlaylistUseCase;

  StreamSubscription<List<PlaylistSong>>? _songsSubscription;

  PlaylistDetailsBloc(
    this._watchPlaylistSongsUseCase,
    this._getAllPlaylistsUseCase,
    this._addSongToPlaylistUseCase,
    this._removeSongFromPlaylistUseCase,
    this._deletePlaylistUseCase,
  ) : super(const PlaylistDetailsState()) {
    on<LoadPlaylistDetailsEvent>(_onLoadPlaylistDetails);
    on<PlaylistSongsUpdatedEvent>(_onSongsUpdated);
    on<AddSongToPlaylistDetailsEvent>(_onAddSong);
    on<RemoveSongFromPlaylistDetailsEvent>(_onRemoveSong);
    on<DeletePlaylistDetailsEvent>(_onDeletePlaylist);
    on<UpdatePlaylistImageEvent>(_onUpdateImage);
  }

  void _onUpdateImage(
    UpdatePlaylistImageEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) {
    emit(state.copyWith(customImagePath: event.imagePath));
  }

  @override
  Future<void> close() {
    _songsSubscription?.cancel();
    return super.close();
  }

  Future<int?> _resolveTargetId(int? givenId, String title) async {
    if (givenId != null && givenId > 0) {
      try {
        final playlists = await _getAllPlaylistsUseCase.execute();
        if (playlists.any((p) => p.id == givenId)) {
          return givenId;
        }
      } catch (_) {}
    }
    if (title.isNotEmpty) {
      try {
        final allPlaylists = await _getAllPlaylistsUseCase.execute();
        for (final p in allPlaylists) {
          if (p.name.trim().toLowerCase() == title.trim().toLowerCase()) {
            return p.id;
          }
        }
      } catch (_) {}
    }
    return null;
  }

  Future<void> _onLoadPlaylistDetails(
    LoadPlaylistDetailsEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) async {
    emit(state.copyWith(
      status: PlaylistDetailsStatus.loading,
      playlistId: event.playlistId,
      title: event.title,
    ));

    try {
      final targetId = await _resolveTargetId(event.playlistId, event.title);
      if (targetId != null) {
        await _songsSubscription?.cancel();
        _songsSubscription = _watchPlaylistSongsUseCase.execute(targetId).listen(
          (songs) {
            add(PlaylistSongsUpdatedEvent(songs: songs));
          },
        );

        final songs = await _watchPlaylistSongsUseCase.execute(targetId).first;
        emit(state.copyWith(
          status: PlaylistDetailsStatus.success,
          playlistId: targetId,
          songs: songs,
        ));
      } else {
        emit(state.copyWith(
          status: PlaylistDetailsStatus.success,
          playlistId: event.playlistId,
          songs: const [],
        ));
      }
    } catch (_) {
      emit(state.copyWith(
        status: PlaylistDetailsStatus.failure,
        playlistId: event.playlistId,
        songs: const [],
      ));
    }
  }

  void _onSongsUpdated(
    PlaylistSongsUpdatedEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) {
    emit(state.copyWith(
      status: PlaylistDetailsStatus.success,
      songs: event.songs,
    ));
  }

  Future<void> _onAddSong(
    AddSongToPlaylistDetailsEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) async {
    final targetId = await _resolveTargetId(state.playlistId, state.title);
    if (targetId == null) return;

    try {
      await _addSongToPlaylistUseCase.execute(
        playlistId: targetId,
        songId: event.track.id.toString(),
        title: event.track.title,
        artist: event.track.artist,
        duration: event.track.durationFormatted,
        path: event.track.path,
      );

      final updatedNewlyAdded = Set<String>.from(state.newlyAddedSongIds)
        ..add(event.track.id.toString());

      emit(state.copyWith(
        playlistId: targetId,
        newlyAddedSongIds: updatedNewlyAdded,
      ));
    } catch (_) {}
  }

  Future<void> _onRemoveSong(
    RemoveSongFromPlaylistDetailsEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) async {
    final targetId = await _resolveTargetId(state.playlistId, state.title);
    if (targetId == null) return;

    try {
      await _removeSongFromPlaylistUseCase.execute(
        playlistId: targetId,
        songId: event.song.songId,
      );
    } catch (_) {}
  }

  Future<void> _onDeletePlaylist(
    DeletePlaylistDetailsEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) async {
    final targetId = await _resolveTargetId(state.playlistId, state.title);
    if (targetId == null) return;

    try {
      await _deletePlaylistUseCase.execute(targetId);
      emit(state.copyWith(songs: const []));
    } catch (_) {}
  }
}
