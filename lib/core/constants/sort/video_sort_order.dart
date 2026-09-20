enum VideoSortOrder {
  ascending,
  descending,
}

extension VideoSortOrderExtension on VideoSortOrder {
  String get displayName {
    switch (this) {
      case VideoSortOrder.ascending:
        return 'Ascending';
      case VideoSortOrder.descending:
        return 'Descending';
    }
  }
}
