import 'package:flutter/material.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingUpNextHint extends StatelessWidget {
  const NowPlayingUpNextHint({super.key, required this.queueCount, this.onTap});

  final int queueCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
      child: TextButton.icon(
        onPressed: onTap,
        style: TextButton.styleFrom(foregroundColor: colors.textPrimary),
        icon: const Icon(Icons.queue_music_rounded),
        label: Text(l10n.playerPlaybackQueue(queueCount.toString())),
      ),
    );
  }
}
