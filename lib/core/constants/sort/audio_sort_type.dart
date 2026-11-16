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
  String getLocalizedName(AppLocalizations localizations) {
    switch (this) {
      case AudioSortType.dateAdded:
        return localizations.sortDateAdded;
      case AudioSortType.title:
        return localizations.sortTitle;
      case AudioSortType.artist:
        return localizations.sortArtist;
      case AudioSortType.album:
        return localizations.sortAlbum;
      case AudioSortType.duration:
        return localizations.sortDuration;
      case AudioSortType.fileSize:
        return localizations.sortFileSize;
    }
  }

  @Deprecated('Use getLocalizedName(localizations) instead')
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
