import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Extension on [BuildContext] that provides easy access to generated localizations.

extension LocalizationExtension on BuildContext {
  // AppLocalizations.of(context) means “get the translations available to this widget Flutter uses context
  // to look up the localization loaded above that widget normally the locale resolved by MaterialApp
  AppLocalizations get currentLocalizations => AppLocalizations.of(this)!;
}
