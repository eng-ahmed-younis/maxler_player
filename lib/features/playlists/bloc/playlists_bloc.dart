import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/usecase/get_all_playlists_use_case.dart';
import 'package:maxler_player/core/database/usecase/create_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/delete_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/add_song_to_playlist_use_case.dart';
import 'package:maxler_player/core/database/usecase/watch_playlist_songs_use_case.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';

@injectable
class PlaylistsBloc extends Bloc<PlaylistsEvent, PlaylistsState> {
  final GetAllPlaylistsUseCase _getAllPlaylistsUseCase;
  final CreatePlaylistUseCase _createPlaylistUseCase;
  final DeletePlaylistUseCase _deletePlaylistUseCase;
  final AddSongToPlaylistUseCase _addSongToPlaylistUseCase;
  final WatchPlaylistSongsUseCase _watchPlaylistSongsUseCase;

  PlaylistsBloc(
    this._getAllPlaylistsUseCase,
    this._createPlaylistUseCase,
    this._deletePlaylistUseCase,
    this._addSongToPlaylistUseCase,
    this._watchPlaylistSongsUseCase,
  ) : super(const PlaylistsState()) {
    on<LoadPlaylistsEvent>(_onLoadPlaylists);
    on<FilterPlaylistsEvent>(_onFilterPlaylists);
    on<TogglePlaylistsViewModeEvent>(_onToggleViewMode);
    on<SelectPlaylistsSortOrderEvent>(_onSelectSortOrder);
    on<CreatePlaylistEvent>(_onCreatePlaylist);
    on<PlayPlaylistEvent>(_onPlayPlaylist);
    on<DeletePlaylistEvent>(_onDeletePlaylist);
    on<BatchEditPlaylistsEvent>(_onBatchEdit);
    on<BackupPlaylistsMetadataEvent>(_onBackupMetadata);
  }

  Future<void> _onLoadPlaylists(
    LoadPlaylistsEvent event,
    Emitter<PlaylistsState> emit,
  ) async {
    emit(state.copyWith(status: PlaylistsStatus.loading));
    try {
      var dbPlaylists = await _getAllPlaylistsUseCase.execute();

      // One-time cleanup of ONLY old hardcoded default sample playlists if they are empty
      for (final p in List.of(dbPlaylists)) {
        if (p.name == 'Late Night Chill' ||
            p.name == 'Roadtrip Heavy Bass' ||
            p.name == 'Acoustic & Classical Sessions' ||
            p.name == 'Offline Video Mixtape') {
          final songs = await _watchPlaylistSongsUseCase.execute(p.id).first;
          if (songs.isEmpty) {
            await _deletePlaylistUseCase.execute(p.id);
          }
        }
      }
      dbPlaylists = await _getAllPlaylistsUseCase.execute();

      final customPlaylists = <CustomPlaylistItemData>[];
      for (final p in dbPlaylists) {
        final songs = await _watchPlaylistSongsUseCase.execute(p.id).first;
        final count = songs.length;
        customPlaylists.add(
          CustomPlaylistItemData(
            id: p.id,
            title: p.name,
            tracksInfo: count == 1 ? '1 track · Custom Vault' : '$count tracks · Custom Vault',
            badgeText: 'Curated Collection',
            badgeIcon: Icons.queue_music_rounded,
            formatTag: 'PLAYLIST',
            thumbnailIcon: Icons.queue_music_rounded,
            thumbnailGradient: const [Color(0xFF2C2214), Color(0xFF14100B)],
          ),
        );
      }

      emit(state.copyWith(
        status: PlaylistsStatus.success,
        customPlaylists: customPlaylists,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: PlaylistsStatus.success,
        customPlaylists: const [],
      ));
    }
  }

  void _onFilterPlaylists(
    FilterPlaylistsEvent event,
    Emitter<PlaylistsState> emit,
  ) {
    emit(state.copyWith(selectedFilterIndex: event.filterIndex));
  }

  void _onToggleViewMode(
    TogglePlaylistsViewModeEvent event,
    Emitter<PlaylistsState> emit,
  ) {
    emit(state.copyWith(isGridView: !state.isGridView));
  }

  void _onSelectSortOrder(
    SelectPlaylistsSortOrderEvent event,
    Emitter<PlaylistsState> emit,
  ) {
    emit(state.copyWith(currentSortType: event.sortType));
  }

  Future<void> _onCreatePlaylist(
    CreatePlaylistEvent event,
    Emitter<PlaylistsState> emit,
  ) async {
    final playlistName =
        event.name.isNotEmpty ? event.name.trim() : 'My Playlist';
    final newId = await _createPlaylistUseCase.execute(
      name: playlistName,
      formatTag: 'PLAYLIST',
    );

    for (final track in event.initialTracks) {
      await _addSongToPlaylistUseCase.execute(
        playlistId: newId,
        songId: track.id.toString(),
        title: track.title,
        artist: track.artist,
        duration: track.durationFormatted,
        path: track.path,
      );
    }

    await Future.delayed(const Duration(milliseconds: 50));
    add(const LoadPlaylistsEvent());
  }

  Future<void> _onDeletePlaylist(
    DeletePlaylistEvent event,
    Emitter<PlaylistsState> emit,
  ) async {
    try {
      await _deletePlaylistUseCase.execute(event.playlistId);
      add(const LoadPlaylistsEvent());
    } catch (_) {}
  }

  void _onPlayPlaylist(
    PlayPlaylistEvent event,
    Emitter<PlaylistsState> emit,
  ) {
    // Play playlist action
  }

  void _onBatchEdit(
    BatchEditPlaylistsEvent event,
    Emitter<PlaylistsState> emit,
  ) {
    // Batch edit action
  }

  void _onBackupMetadata(
    BackupPlaylistsMetadataEvent event,
    Emitter<PlaylistsState> emit,
  ) {
    // Backup metadata action
  }
}
