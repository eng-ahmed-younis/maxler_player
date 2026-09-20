import 'package:maxler_player/core/l10n/app_localizations.dart';

enum AudioSortOrder {
  ascending,
  descending,
}

extension AudioSortOrderExtension on AudioSortOrder {
  String getLocalizedName(AppLocalizations l10n) {
    switch (this) {
      case AudioSortOrder.ascending:
        return l10n.sortAscending;
      case AudioSortOrder.descending:
        return l10n.sortDescending;
    }
  }

  @Deprecated('Use getLocalizedName(l10n) instead')
  String get displayName {
    switch (this) {
      case AudioSortOrder.ascending:
        return 'Ascending';
      case AudioSortOrder.descending:
        return 'Descending';
    }
  }
}
