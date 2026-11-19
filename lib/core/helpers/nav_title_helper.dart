import 'package:maxler_player/core/l10n/app_localizations.dart';

abstract final class NavTitleHelper {
  const NavTitleHelper._();

  /// Maps navigation tab index to its localized title string.
  static String getTitleForIndex({
    required AppLocalizations localizations,
    required int index,
  }) {
    switch (index) {
      case 0:
        return localizations.homeTitle;
      case 1:
        return localizations.navMusic;
      case 2:
        return localizations.navVideos;
      case 3:
        return localizations.navPlaylists;
      case 4:
        return localizations.navSettings;
      default:
        return localizations.homeTitle;
    }
  }
}
