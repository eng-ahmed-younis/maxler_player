import 'package:flutter/material.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/ui_models/more/more_item.dart';

abstract final class MoreOptions {
  static List<MoreItem> getItems(AppLocalizations l10n) => [
        MoreItem(
          icon: Icons.folder_open_rounded,
          title: l10n.openLocalMediaTitle,
          subtitle: l10n.openLocalMediaDescription,
          route: AppRoutes.openLocalMedia,
        ),
        MoreItem(
          icon: Icons.link_rounded,
          title: l10n.mediaLinkTitle,
          subtitle: l10n.mediaLinkDescription,
          route: AppRoutes.playMediaLink,
        ),

        // 1. FM Radio Module (راديو FM)
        MoreItem(
          icon: Icons.radio_rounded,
          title: l10n.fmRadioTitle,
          subtitle: l10n.fmRadioSubtitle,
          route: AppRoutes.fmRadio,
          badgeText: l10n.liveBadge,
        ),

        // 2. Online Music Module (الموسيقى عبر الإنترنت)
        MoreItem(
          icon: Icons.headphones_rounded,
          title: l10n.onlineMusicTitle,
          subtitle: l10n.onlineMusicSubtitle,
          route: AppRoutes.onlineMusic,
          badgeText: l10n.onlineBadge,
        ),
      ];
}
