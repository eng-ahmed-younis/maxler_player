import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';

extension PlaylistSongX on PlaylistSong {
  LocalAudioTrack toLocalAudioTrack(
    BuildContext context,
    String playlistTitle,
  ) {
    final homeTracks = context.read<HomeBloc>().state.audioTracks;
    final match = homeTracks.cast<LocalAudioTrack?>().firstWhere(
      (t) => t != null && (t.id.toString() == songId || t.path == path),
      orElse: () => null,
    );
    if (match != null) return match;

    return LocalAudioTrack(
      id: int.tryParse(songId) ?? id,
      title: title,
      artist: artist ?? 'Unknown Artist',
      album: playlistTitle,
      durationMs:
          (duration ?? '')
              .split(':')
              .fold<int>(
                0,
                (seconds, part) => seconds * 60 + (int.tryParse(part) ?? 0),
              ) *
          1000,
      path: path ?? '',
      fileSize: 0,
      fileFormat: path != null && path!.contains('.')
          ? path!.split('.').last
          : 'mp3',
    );
  }

  void play(
    BuildContext context,
    String playlistTitle,
    List<PlaylistSong> songs,
  ) {
    final track = toLocalAudioTrack(context, playlistTitle);
    final queue = songs
        .map((song) => song.toLocalAudioTrack(context, playlistTitle))
        .where((track) => track.path.isNotEmpty)
        .toList();
    context.read<HomeBloc>().add(
      HomeEvent.playTrack(track: track, queue: queue),
    );
  }
}
