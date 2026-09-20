enum AudioSortOrder {
  ascending,
  descending,
}

extension AudioSortOrderExtension on AudioSortOrder {
  String get displayName {
    switch (this) {
      case AudioSortOrder.ascending:
        return 'Ascending';
      case AudioSortOrder.descending:
        return 'Descending';
    }
  }
}
