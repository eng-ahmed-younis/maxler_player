import 'package:flutter/material.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class VideoPlayerIllustration extends StatelessWidget {
  const VideoPlayerIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = context.appColors;

    // Excludes decorative artwork from accessibility semantics tree so TalkBack/VoiceOver focuses on primary text & controls.
    return ExcludeSemantics(
      child: FittedBox(
        fit: BoxFit.contain,
        child: Container(
          width: 380,
          padding: const EdgeInsets.fromLTRB(13, 17, 13, 18),
          decoration: _panel(radius: 15, colors: colors),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _PlayerPreview(colors: colors),
              const SizedBox(height: 13),
              Row(
                children: [
                  Expanded(
                    child: _FormatTile(
                      title: '4K HDR',
                      subtitle: l10n.ultraHd,
                      colors: colors,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FormatTile(
                      title: 'MKV',
                      subtitle: l10n.multiTrack,
                      colors: colors,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FormatTile(
                      title: 'MP4',
                      subtitle: l10n.universalFormat,
                      colors: colors,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayerPreview extends StatelessWidget {
  const _PlayerPreview({required this.colors});

  final AppThemeColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;

    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: colors.outline.withValues(alpha: 0.3)),
        gradient: RadialGradient(
          center: const Alignment(-0.65, 0.12),
          radius: 0.92,
          colors: [
            colors.primaryGoldDark,
            colors.surfaceContainerLow,
            colors.surfaceContainerLowest,
          ],
          stops: const [0, 0.40, 1],
        ),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            top: 7,
            start: 6,
            end: 6,
            child: Row(
              children: [
                _PlayerBadge('4K HDR', highlighted: true, colors: colors),
                const SizedBox(width: 6),
                _PlayerBadge('60 FPS', colors: colors),
                const Spacer(),
                _PlayerBadge(
                  l10n.hardwareAccel,
                  highlighted: true,
                  showDot: true,
                  colors: colors,
                ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 70,
            start: 0,
            end: 0,
            child: Center(child: _PlaySymbol(colors: colors)),
          ),
          PositionedDirectional(
            top: 146,
            start: 0,
            end: 0,
            child: Center(child: _ScenePreview(colors: colors)),
          ),
          PositionedDirectional(
            start: 11,
            end: 11,
            bottom: 10,
            child: _Timeline(colors: colors),
          ),
        ],
      ),
    );
  }
}

class _PlaySymbol extends StatefulWidget {
  const _PlaySymbol({required this.colors});

  final AppThemeColors colors;

  @override
  State<_PlaySymbol> createState() => _PlaySymbolState();
}

class _PlaySymbolState extends State<_PlaySymbol>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.94, end: 1.08).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      ),
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: widget.colors.primaryGold),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [widget.colors.primaryGold, widget.colors.goldAccent],
          ),
          boxShadow: [
            BoxShadow(
              color: widget.colors.primaryGold.withValues(alpha: 0.45),
              blurRadius: 23,
              spreadRadius: 2,
            ),
          ],
        ),
        child: const Center(
          child: Icon(Icons.play_arrow_rounded, size: 44, color: Colors.black),
        ),
      ),
    );
  }
}

class _PlayerBadge extends StatelessWidget {
  const _PlayerBadge(
    this.label, {
    required this.colors,
    this.highlighted = false,
    this.showDot = false,
  });

  final String label;
  final AppThemeColors colors;
  final bool highlighted;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: highlighted
              ? colors.primaryGold
              : colors.outline.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Icon(Icons.circle, size: 9, color: colors.primaryGold),
            const SizedBox(width: 6),
          ],
          _ArtworkLabel(
            label,
            size: showDot ? 12 : 14,
            color: highlighted ? colors.primaryGold : colors.textSecondary,
            weight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}

class _ScenePreview extends StatelessWidget {
  const _ScenePreview({required this.colors});

  final AppThemeColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;

    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: _panel(radius: 7, colors: colors),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: colors.outline.withValues(alpha: 0.3)),
            ),
            child: _ArtworkLabel(
              '01:24',
              size: 10,
              color: colors.primaryGold,
              weight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 8),
          _ArtworkLabel(l10n.scenePreview, size: 11, color: colors.textSecondary),
          const SizedBox(width: 3),
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.colors});

  final AppThemeColors colors;

  @override
  Widget build(BuildContext context) {
    const progress = 0.60;
    const thumbSize = 10.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: thumbSize,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final thumbLeft = (constraints.maxWidth - thumbSize) * progress;
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  PositionedDirectional(
                    start: 0,
                    end: 0,
                    top: 2,
                    height: 6,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: colors.outline.withValues(alpha: 0.3)),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: 0,
                    top: 2,
                    width: thumbLeft + thumbSize / 2,
                    height: 6,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.primaryGold,
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: colors.primaryGold.withValues(alpha: 0.4),
                            blurRadius: 7,
                          ),
                        ],
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: thumbLeft,
                    top: 0,
                    width: thumbSize,
                    height: thumbSize,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.primaryGold,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: colors.primaryGold.withValues(alpha: 0.5),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _ArtworkLabel('01:24:10', size: 12, color: colors.textSecondary),
            _ArtworkLabel('02:18:45', size: 12, color: colors.textSecondary),
          ],
        ),
      ],
    );
  }
}

class _FormatTile extends StatelessWidget {
  const _FormatTile({
    required this.title,
    required this.subtitle,
    required this.colors,
  });

  final String title;
  final String subtitle;
  final AppThemeColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: _panel(radius: 9, colors: colors),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ArtworkLabel(title, size: 16, weight: FontWeight.w800, color: colors.textPrimary),
          const SizedBox(height: 5),
          _ArtworkLabel(subtitle, size: 13, color: colors.textSecondary),
        ],
      ),
    );
  }
}

class _ArtworkLabel extends StatelessWidget {
  const _ArtworkLabel(
    this.label, {
    required this.size,
    this.color,
    this.weight = FontWeight.w500,
  });

  final String label;
  final double size;
  final Color? color;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      maxLines: 1,
      textScaler: TextScaler.noScaling,
      style: TextStyle(
        color: color ?? Colors.white,
        fontSize: size,
        fontWeight: weight,
        height: 1.1,
        decoration: TextDecoration.none,
      ),
    );
  }
}

BoxDecoration _panel({
  required double radius,
  required AppThemeColors colors,
}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: colors.outline.withValues(alpha: 0.25)),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        colors.surfaceContainerLow,
        colors.surfaceContainerLowest,
      ],
    ),
  );
}
