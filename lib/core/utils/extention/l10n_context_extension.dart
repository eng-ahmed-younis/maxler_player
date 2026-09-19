import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Extension on [BuildContext] that provides easy access to generated localizations.
///
/// Example:
/// ```dart
/// final text = context.l10n.skip;
/// ```
extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
