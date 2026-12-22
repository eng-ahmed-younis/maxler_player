import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

sealed class PlaylistDetailsEvent extends Equatable {
  const PlaylistDetailsEvent();

  @override
  List<Object?> get props => [];
}

final class LoadPlaylistDetailsEvent extends PlaylistDetailsEvent {
  final int? playlistId;
  final String title;

  const LoadPlaylistDetailsEvent({
    required this.playlistId,
    required this.title,
  });

  @override
  List<Object?> get props => [playlistId, title];
}

final class PlaylistSongsUpdatedEvent extends PlaylistDetailsEvent {
  final List<PlaylistSong> songs;

  const PlaylistSongsUpdatedEvent({
    required this.songs,
  });

  @override
  List<Object?> get props => [songs];
}

final class AddSongToPlaylistDetailsEvent extends PlaylistDetailsEvent {
  final LocalAudioTrack track;

  const AddSongToPlaylistDetailsEvent({
    required this.track,
  });

  @override
  List<Object?> get props => [track];
}

final class RemoveSongFromPlaylistDetailsEvent extends PlaylistDetailsEvent {
  final PlaylistSong song;

  const RemoveSongFromPlaylistDetailsEvent({
    required this.song,
  });

  @override
  List<Object?> get props => [song];
}

final class DeletePlaylistDetailsEvent extends PlaylistDetailsEvent {
  const DeletePlaylistDetailsEvent();
}

final class UpdatePlaylistImageEvent extends PlaylistDetailsEvent {
  final String imagePath;

  const UpdatePlaylistImageEvent({required this.imagePath});

  @override
  List<Object?> get props => [imagePath];
}

