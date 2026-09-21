import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/usecase/get_all_playlists_use_case.dart';
import 'package:maxler_player/core/database/usecase/create_playlist_use_case.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';

@injectable
class PlaylistsBloc extends Bloc<PlaylistsEvent, PlaylistsState> {
  final GetAllPlaylistsUseCase _getAllPlaylistsUseCase;
  final CreatePlaylistUseCase _createPlaylistUseCase;
  final DatabaseRepository _databaseRepository;

  PlaylistsBloc(
    this._getAllPlaylistsUseCase,
    this._createPlaylistUseCase,
    this._databaseRepository,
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

  static const List<CustomPlaylistItemData> _defaultPlaylists = [
    CustomPlaylistItemData(
      title: 'Late Night Chill',
      tracksInfo: '48 tracks · 3h 12m · Ambient & Lo-Fi',
      badgeText: 'Downloaded Master',
      badgeIcon: Icons.check_circle_rounded,
      formatTag: 'FLAC',
      thumbnailIcon: Icons.nights_stay_rounded,
      thumbnailGradient: [Color(0xFF2C2417), Color(0xFF14120D)],
    ),
    CustomPlaylistItemData(
      title: 'Roadtrip Heavy Bass',
      tracksInfo: '62 tracks · 4h 05m · Electronic & Wave',
      badgeText: 'Acoustic EQ Tuned',
      badgeIcon: Icons.bar_chart_rounded,
      formatTag: '24-BIT',
      thumbnailIcon: Icons.directions_car_rounded,
      thumbnailGradient: [Color(0xFF211E18), Color(0xFF0F0E0B)],
    ),
    CustomPlaylistItemData(
      title: 'Acoustic & Classical Sessions',
      tracksInfo: '34 tracks · 2h 45m · Symphony & Solo',
      badgeText: 'Updated 2 days ago',
      badgeIcon: Icons.schedule_rounded,
      formatTag: 'DSD',
      thumbnailIcon: Icons.piano_rounded,
      thumbnailGradient: [Color(0xFF2E2214), Color(0xFF13100B)],
    ),
    CustomPlaylistItemData(
      title: 'Offline Video Mixtape',
      tracksInfo: '18 videos · 52.4 GB · Dolby Vision',
      badgeText: 'Maxler Cinema Stream',
      badgeIcon: Icons.movie_filter_rounded,
      formatTag: '4K HDR',
      thumbnailIcon: Icons.movie_creation_rounded,
      thumbnailGradient: [Color(0xFF1A1F2B), Color(0xFF0B0E14)],
    ),
  ];

  Future<void> _onLoadPlaylists(
    LoadPlaylistsEvent event,
    Emitter<PlaylistsState> emit,
  ) async {
    emit(state.copyWith(status: PlaylistsStatus.loading));
    try {
      var dbPlaylists = await _getAllPlaylistsUseCase.execute();
      if (dbPlaylists.isEmpty) {
        for (final item in _defaultPlaylists) {
          await _createPlaylistUseCase.execute(
            name: item.title,
            formatTag: item.formatTag,
          );
        }
        dbPlaylists = await _getAllPlaylistsUseCase.execute();
      }

      final customPlaylists = dbPlaylists.map((p) {
        final match = _defaultPlaylists.firstWhere(
          (def) => def.title.toLowerCase() == p.name.toLowerCase(),
          orElse: () => CustomPlaylistItemData(
            id: p.id,
            title: p.name,
            tracksInfo: '0 tracks · 0m · Custom Set',
            badgeText: 'Saved in Database',
            badgeIcon: Icons.storage_rounded,
            formatTag: p.formatTag,
            thumbnailIcon: Icons.queue_music_rounded,
            thumbnailGradient: const [Color(0xFF262015), Color(0xFF12100A)],
          ),
        );
        return CustomPlaylistItemData(
          id: p.id,
          title: p.name,
          tracksInfo: match.tracksInfo,
          badgeText: match.badgeText,
          badgeIcon: match.badgeIcon,
          formatTag: p.formatTag,
          thumbnailIcon: match.thumbnailIcon,
          thumbnailGradient: match.thumbnailGradient,
        );
      }).toList();

      emit(state.copyWith(
        status: PlaylistsStatus.success,
        customPlaylists: customPlaylists,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: PlaylistsStatus.success,
        customPlaylists: _defaultPlaylists,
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
        event.name.isNotEmpty ? event.name.trim() : 'New Custom Playlist';
    final newId = await _createPlaylistUseCase.execute(
      name: playlistName,
      formatTag: event.formatTag,
    );

    final newPlaylist = CustomPlaylistItemData(
      id: newId,
      title: playlistName,
      tracksInfo: '0 tracks · 0m · Custom Set',
      badgeText: 'Created Recently',
      badgeIcon: Icons.playlist_add_check_rounded,
      formatTag: event.formatTag,
      thumbnailIcon: Icons.queue_music_rounded,
      thumbnailGradient: const [Color(0xFF262015), Color(0xFF12100A)],
    );
    final updatedList = List<CustomPlaylistItemData>.from(state.customPlaylists)
      ..insert(0, newPlaylist);

    emit(state.copyWith(customPlaylists: updatedList));
  }

  Future<void> _onDeletePlaylist(
    DeletePlaylistEvent event,
    Emitter<PlaylistsState> emit,
  ) async {
    try {
      await _databaseRepository.deletePlaylist(event.playlistId);
      final updatedList = state.customPlaylists
          .where((p) => p.id != event.playlistId)
          .toList();
      emit(state.copyWith(customPlaylists: updatedList));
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
