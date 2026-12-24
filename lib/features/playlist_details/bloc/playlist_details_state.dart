import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/database/app_database.dart';

enum PlaylistDetailsStatus { initial, loading, success, failure }

class PlaylistDetailsState extends Equatable {
  final PlaylistDetailsStatus status;
  final int? playlistId;
  final String title;
  final List<PlaylistSong> songs;
  final Set<String> newlyAddedSongIds;
  final String? customImagePath;
  final int coverSaveFailures;

  const PlaylistDetailsState({
    this.status = PlaylistDetailsStatus.initial,
    this.playlistId,
    this.title = '',
    this.songs = const [],
    this.newlyAddedSongIds = const {},
    this.customImagePath,
    this.coverSaveFailures = 0,
  });

  PlaylistDetailsState copyWith({
    PlaylistDetailsStatus? status,
    int? playlistId,
    String? title,
    List<PlaylistSong>? songs,
    Set<String>? newlyAddedSongIds,
    String? customImagePath,
    int? coverSaveFailures,
  }) {
    return PlaylistDetailsState(
      status: status ?? this.status,
      playlistId: playlistId ?? this.playlistId,
      title: title ?? this.title,
      songs: songs ?? this.songs,
      newlyAddedSongIds: newlyAddedSongIds ?? this.newlyAddedSongIds,
      customImagePath: customImagePath ?? this.customImagePath,
      coverSaveFailures: coverSaveFailures ?? this.coverSaveFailures,
    );
  }

  @override
  List<Object?> get props => [status, playlistId, title, songs, newlyAddedSongIds, customImagePath, coverSaveFailures];
}
