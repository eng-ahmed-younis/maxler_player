enum AudioSortType {
  dateAdded,
  title,
  artist,
  album,
  duration,
  fileSize,
}

extension AudioSortTypeExtension on AudioSortType {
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
