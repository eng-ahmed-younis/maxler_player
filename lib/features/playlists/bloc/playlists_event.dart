import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

sealed class PlaylistsEvent {
  const PlaylistsEvent();

  const factory PlaylistsEvent.loadPlaylists() = LoadPlaylistsEvent;

  const factory PlaylistsEvent.filterPlaylists({required int filterIndex}) =
      FilterPlaylistsEvent;

  const factory PlaylistsEvent.toggleViewMode() = TogglePlaylistsViewModeEvent;

  const factory PlaylistsEvent.selectSortOrder({required String sortType}) =
      SelectPlaylistsSortOrderEvent;

  const factory PlaylistsEvent.createPlaylist({
    required String name,
    String formatTag,
    List<LocalAudioTrack> initialTracks,
  }) = CreatePlaylistEvent;

  const factory PlaylistsEvent.playPlaylist({required String playlistTitle}) =
      PlayPlaylistEvent;

  const factory PlaylistsEvent.deletePlaylist({required int playlistId}) =
      DeletePlaylistEvent;

  const factory PlaylistsEvent.batchEdit() = BatchEditPlaylistsEvent;

  const factory PlaylistsEvent.backupMetadata() = BackupPlaylistsMetadataEvent;
}

final class LoadPlaylistsEvent extends PlaylistsEvent {
  const LoadPlaylistsEvent();
}

final class FilterPlaylistsEvent extends PlaylistsEvent {
  final int filterIndex;
  const FilterPlaylistsEvent({required this.filterIndex});
}

final class TogglePlaylistsViewModeEvent extends PlaylistsEvent {
  const TogglePlaylistsViewModeEvent();
}

final class SelectPlaylistsSortOrderEvent extends PlaylistsEvent {
  final String sortType;
  const SelectPlaylistsSortOrderEvent({required this.sortType});
}

final class CreatePlaylistEvent extends PlaylistsEvent {
  final String name;
  final String formatTag;
  final List<LocalAudioTrack> initialTracks;
  const CreatePlaylistEvent({
    required this.name,
    this.formatTag = 'PLAYLIST',
    this.initialTracks = const [],
  });
}

final class PlayPlaylistEvent extends PlaylistsEvent {
  final String playlistTitle;
  const PlayPlaylistEvent({required this.playlistTitle});
}

final class DeletePlaylistEvent extends PlaylistsEvent {
  final int playlistId;
  const DeletePlaylistEvent({required this.playlistId});
}

final class BatchEditPlaylistsEvent extends PlaylistsEvent {
  const BatchEditPlaylistsEvent();
}

final class BackupPlaylistsMetadataEvent extends PlaylistsEvent {
  const BackupPlaylistsMetadataEvent();
}
