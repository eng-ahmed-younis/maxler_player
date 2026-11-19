import 'package:maxler_player/core/l10n/app_localizations.dart';

enum AudioSortOrder {
  ascending,
  descending,
}

extension AudioSortOrderExtension on AudioSortOrder {
  String getLocalizedName(AppLocalizations localizations) {
    switch (this) {
      case AudioSortOrder.ascending:
        return localizations.sortAscending;
      case AudioSortOrder.descending:
        return localizations.sortDescending;
    }
  }

  @Deprecated('Use getLocalizedName(localizations) instead')
  String get displayName {
    switch (this) {
      case AudioSortOrder.ascending:
        return 'Ascending';
      case AudioSortOrder.descending:
        return 'Descending';
    }
  }
}
