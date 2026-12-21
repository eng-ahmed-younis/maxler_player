import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_event.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_state.dart';

@injectable
class PlaylistDetailsBloc
    extends Bloc<PlaylistDetailsEvent, PlaylistDetailsState> {
  final DatabaseRepository _dbRepo;

  PlaylistDetailsBloc(this._dbRepo) : super(const PlaylistDetailsState()) {
    on<LoadPlaylistDetailsEvent>(_onLoadPlaylistDetails);
    on<AddSongToPlaylistDetailsEvent>(_onAddSong);
    on<RemoveSongFromPlaylistDetailsEvent>(_onRemoveSong);
    on<DeletePlaylistDetailsEvent>(_onDeletePlaylist);
  }

  Future<int?> _resolveTargetId(int? givenId, String title) async {
    if (givenId != null && givenId > 0) {
      return givenId;
    }
    try {
      final allPlaylists = await _dbRepo.getAllPlaylists();
      for (final p in allPlaylists) {
        if (p.name.trim().toLowerCase() == title.trim().toLowerCase()) {
          return p.id;
        }
      }
    } catch (_) {}
    return null;
  }

  Future<void> _onLoadPlaylistDetails(
    LoadPlaylistDetailsEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) async {
    emit(state.copyWith(
      status: PlaylistDetailsStatus.loading,
      title: event.title,
    ));

    try {
      final targetId = await _resolveTargetId(event.playlistId, event.title);
      if (targetId != null) {
        final songs = await _dbRepo.getSongsForPlaylist(targetId);
        emit(state.copyWith(
          status: PlaylistDetailsStatus.success,
          playlistId: targetId,
          songs: songs,
        ));
      } else {
        emit(state.copyWith(
          status: PlaylistDetailsStatus.success,
          songs: const [],
        ));
      }
    } catch (_) {
      emit(state.copyWith(
        status: PlaylistDetailsStatus.failure,
        songs: const [],
      ));
    }
  }

  Future<void> _onAddSong(
    AddSongToPlaylistDetailsEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) async {
    final targetId = await _resolveTargetId(state.playlistId, state.title);
    if (targetId == null) return;

    try {
      await _dbRepo.addSongToPlaylist(
        playlistId: targetId,
        songId: event.track.id.toString(),
        title: event.track.title,
        artist: event.track.artist,
        duration: event.track.durationFormatted,
        path: event.track.path,
      );

      final songs = await _dbRepo.getSongsForPlaylist(targetId);
      final updatedNewlyAdded = Set<String>.from(state.newlyAddedSongIds)
        ..add(event.track.id.toString());

      emit(state.copyWith(
        playlistId: targetId,
        songs: songs,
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
      await _dbRepo.removeSongFromPlaylist(
        playlistId: targetId,
        songId: event.song.songId,
      );
      final songs = await _dbRepo.getSongsForPlaylist(targetId);
      emit(state.copyWith(songs: songs));
    } catch (_) {}
  }

  Future<void> _onDeletePlaylist(
    DeletePlaylistDetailsEvent event,
    Emitter<PlaylistDetailsState> emit,
  ) async {
    final targetId = await _resolveTargetId(state.playlistId, state.title);
    if (targetId == null) return;

    try {
      await _dbRepo.deletePlaylist(targetId);
      emit(state.copyWith(songs: const []));
    } catch (_) {}
  }
}
