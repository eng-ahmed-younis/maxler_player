enum VideoSortType {
  dateAdded,
  title,
  duration,
  fileSize,
  resolution,
}

extension VideoSortTypeExtension on VideoSortType {
  String get displayName {
    switch (this) {
      case VideoSortType.dateAdded:
        return 'Date Added';
      case VideoSortType.title:
        return 'Title (A-Z)';
      case VideoSortType.duration:
        return 'Duration';
      case VideoSortType.fileSize:
        return 'File Size';
      case VideoSortType.resolution:
        return 'Resolution';
    }
  }
}
