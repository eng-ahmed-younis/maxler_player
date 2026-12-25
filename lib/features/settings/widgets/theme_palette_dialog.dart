import 'package:flutter/material.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/theme/app_palette.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';

extension AppPaletteLabels on AppPalette {
  ({String name, String description}) labels(AppLocalizations l10n) =>
      switch (this) {
        AppPalette.classic => (
          name: l10n.themePaletteClassic,
          description: l10n.themePaletteClassicDescription,
        ),
        AppPalette.prism => (
          name: l10n.themePalettePrism,
          description: l10n.themePalettePrismDescription,
        ),
        AppPalette.aurora => (
          name: l10n.themePaletteAurora,
          description: l10n.themePaletteAuroraDescription,
        ),
        AppPalette.mosaic => (
          name: l10n.themePaletteMosaic,
          description: l10n.themePaletteMosaicDescription,
        ),
        AppPalette.sunset => (
          name: l10n.themePaletteSunset,
          description: l10n.themePaletteSunsetDescription,
        ),
      };
}

class ThemePaletteDialog extends StatefulWidget {
  const ThemePaletteDialog({
    super.key,
    required this.currentPalette,
    required this.oledBlack,
  });

  final AppPalette currentPalette;
  final bool oledBlack;

  @override
  State<ThemePaletteDialog> createState() => _ThemePaletteDialogState();
}

class _ThemePaletteDialogState extends State<ThemePaletteDialog> {
  late AppPalette _previewPalette = widget.currentPalette;

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final labels = _previewPalette.labels(l10n);
    final previewTheme = Theme.of(context).brightness == Brightness.dark
        ? AppThemes.dark(widget.oledBlack, _previewPalette)
        : AppThemes.lightFor(_previewPalette);

    return AlertDialog(
      title: Text(l10n.themePalettePreviewTitle),
      scrollable: true,
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final palette in AppPalette.values)
                  ChoiceChip(
                    label: Text(palette.labels(l10n).name),
                    selected: palette == _previewPalette,
                    onSelected: (selected) {
                      if (selected) setState(() => _previewPalette = palette);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(labels.description),
            const SizedBox(height: 12),
            _PaletteScreenPreview(theme: previewTheme),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _previewPalette == widget.currentPalette
              ? null
              : () => Navigator.of(context).pop(_previewPalette),
          child: Text(l10n.themePaletteApply),
        ),
      ],
    );
  }
}

class _PaletteScreenPreview extends StatelessWidget {
  const _PaletteScreenPreview({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final colors = theme.extension<AppThemeColors>()!;
    final l10n = context.currentLocalizations;

    return DecoratedBox(
      key: const ValueKey('palette-preview-surface'),
      decoration: BoxDecoration(
        color: colors.background,
        gradient: colors.pageGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.navHome, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            ExcludeSemantics(
              child: Row(
                children: [
                  for (final (index, icon) in [
                    Icons.music_note_rounded,
                    Icons.video_library_outlined,
                  ].indexed) ...[
                    if (index != 0) const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        height: 42,
                        decoration: BoxDecoration(
                          color: index == 0
                              ? colors.surfaceContainerLow
                              : colors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: colors.outlineVariant),
                        ),
                        child: Icon(
                          icon,
                          color: index == 0
                              ? colors.primaryGold
                              : colors.primaryGoldLight,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            _MiniPlayerPreview(theme: theme),
            const SizedBox(height: 8),
            ExcludeSemantics(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: colors.bottomNavBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(
                      Icons.home_rounded,
                      color: colors.primaryGold,
                      size: 20,
                    ),
                    Icon(
                      Icons.music_note_rounded,
                      color: colors.textSecondary,
                      size: 20,
                    ),
                    Icon(
                      Icons.tune_rounded,
                      color: colors.textSecondary,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniPlayerPreview extends StatelessWidget {
  const _MiniPlayerPreview({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = theme.extension<AppThemeColors>()!;
    final swatches = [
      colors.primaryGold,
      colors.primaryGoldLight,
      colors.goldAccent,
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.miniPlayerBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.goldAccent.withValues(alpha: 0.38)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        colors.audioCardGradientStart,
                        colors.audioCardGradientMid,
                        colors.audioCardGradientEnd,
                      ],
                      begin: AlignmentDirectional.topStart,
                      end: AlignmentDirectional.bottomEnd,
                    ),
                  ),
                  child: Icon(Icons.album_outlined, color: colors.primaryGold),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.nowPlayingHeader,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                const SizedBox(width: 8),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.primaryGold,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: colors.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: 0.38,
                color: colors.primaryGoldLight,
                backgroundColor: colors.outlineVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: Wrap(
                spacing: 8,
                children: [
                  for (final color in swatches)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.outline),
                      ),
                      child: const SizedBox.square(dimension: 20),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
