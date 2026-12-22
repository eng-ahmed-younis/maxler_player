import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';

extension PlaylistSongX on PlaylistSong {
  LocalAudioTrack toLocalAudioTrack(BuildContext context, String playlistTitle) {
    final homeTracks = context.read<HomeBloc>().state.audioTracks;
    final match = homeTracks.cast<LocalAudioTrack?>().firstWhere(
          (t) =>
              t != null &&
              (t.id.toString() == songId ||
                  t.path == path ||
                  t.title == title),
          orElse: () => null,
        );
    if (match != null) return match;

    return LocalAudioTrack(
      id: int.tryParse(songId) ?? id,
      title: title,
      artist: artist ?? 'Unknown Artist',
      album: playlistTitle,
      durationMs: 240000,
      path: path ?? '',
      fileSize: 1024 * 1024 * 5,
      fileFormat: path != null && path!.contains('.')
          ? path!.split('.').last
          : 'mp3',
      bitrate: 320000,
      sampleRate: 44100,
    );
  }

  void play(BuildContext context, String playlistTitle) {
    final track = toLocalAudioTrack(context, playlistTitle);
    context.read<HomeBloc>().add(HomeEvent.playTrack(track: track));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.currentLocalizations.playingTrackMsg(track.title)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
