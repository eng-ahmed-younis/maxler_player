import 'package:maxler_player/core/l10n/app_localizations.dart';

enum AudioSortType {
  dateAdded,
  title,
  artist,
  album,
  duration,
  fileSize,
}

extension AudioSortTypeExtension on AudioSortType {
  String getLocalizedName(AppLocalizations l10n) {
    switch (this) {
      case AudioSortType.dateAdded:
        return l10n.sortDateAdded;
      case AudioSortType.title:
        return l10n.sortTitle;
      case AudioSortType.artist:
        return l10n.sortArtist;
      case AudioSortType.album:
        return l10n.sortAlbum;
      case AudioSortType.duration:
        return l10n.sortDuration;
      case AudioSortType.fileSize:
        return l10n.sortFileSize;
    }
  }

  @Deprecated('Use getLocalizedName(l10n) instead')
  String get displayName {
    switch (this) {
      case AudioSortType.dateAdded:
        return 'Date Added';
      case AudioSortType.title:
        return 'Title (A-Z)';
      case AudioSortType.artist:
        return 'Artist Name';
      case AudioSortType.album:
        return 'Album Name';
      case AudioSortType.duration:
        return 'Duration';
      case AudioSortType.fileSize:
        return 'File Size';
    }
  }
}
