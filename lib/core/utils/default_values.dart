import 'package:flutter/widgets.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/constants/sort/video_sort_order.dart';
import 'package:maxler_player/core/constants/sort/video_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';

abstract final class DefaultValues {
  static const String string = '';
  static const bool boolean = false;
  static const int integer = 0;
  static const double doubleValue = 0.0;

  static const AudioSortType defaultAudioSortType = AudioSortType.dateAdded;
  static const AudioSortOrder defaultAudioSortOrder = AudioSortOrder.descending;
  static const VideoSortType defaultVideoSortType = VideoSortType.dateAdded;
  static const VideoSortOrder defaultVideoSortOrder = VideoSortOrder.descending;

  static const LocalAudioTrack defaultQuranTrack = LocalAudioTrack(
    id: -1,
    title: 'Surah Al-Anbiya (Verse 18)',
    artist: 'Sheikh Abdul Basit bin Abdul Samad',
    album: 'Holy Quran Recitations',
    durationMs: 38000,
    path: 'assets/audio/al-anbiya_018.mp3',
    fileSize: 272384,
    fileFormat: 'mp3',
    albumArtUri: 'assets/images/abdelbaset_cover.png',
  );

  static LocalAudioTrack getDefaultQuranTrack(BuildContext context) {
    final l10n = context.currentLocalizations;
    return LocalAudioTrack(
      id: -1,
      title: l10n.defaultQuranTrackTitle,
      artist: l10n.defaultQuranTrackArtist,
      album: l10n.defaultQuranTrackAlbum,
      durationMs: 38000,
      path: 'assets/audio/al-anbiya_018.mp3',
      fileSize: 272384,
      fileFormat: 'mp3',
      albumArtUri: 'assets/images/abdelbaset_cover.png',
    );
  }
}

extension LocalAudioTrackLocalization on LocalAudioTrack {
  String displayTitle(BuildContext context) {
    if (id == -1) {
      return context.currentLocalizations.defaultQuranTrackTitle;
    }
    return title;
  }

  String displayArtist(BuildContext context) {
    if (id == -1) {
      return context.currentLocalizations.defaultQuranTrackArtist;
    }
    return artist;
  }

  String displayAlbum(BuildContext context) {
    if (id == -1) {
      return context.currentLocalizations.defaultQuranTrackAlbum;
    }
    return album;
  }
}
