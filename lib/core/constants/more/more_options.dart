import 'package:flutter/material.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/ui_models/more/more_item.dart';

abstract final class MoreOptions {
  static List<MoreItem> getItems(AppLocalizations l10n) => [
        MoreItem(
          icon: Icons.radio_rounded,
          title: l10n.fmRadioTitle,
          subtitle: l10n.fmRadioSubtitle,
          route: AppRoutes.fmRadio,
          badgeText: l10n.liveBadge,
        ),
      ];
}
