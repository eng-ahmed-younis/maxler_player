import 'package:flutter/material.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';

const _gold = Color(0xFFFFD84F);
const _white = Color(0xFFF5F5F5);
const _muted = Color(0xFFCCD4DF);
const _border = Color(0xFF484B4F);

class VideoPlayerIllustration extends StatelessWidget {
  const VideoPlayerIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;

    return ExcludeSemantics(
      child: FittedBox(
        fit: BoxFit.contain,
        child: Container(
          width: 380,
          padding: const EdgeInsets.fromLTRB(13, 17, 13, 18),
          decoration: _panel(radius: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _PlayerPreview(),
              const SizedBox(height: 13),
              Row(
                children: [
                  Expanded(
                    child: _FormatTile(title: '4K HDR', subtitle: l10n.ultraHd),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FormatTile(title: 'MKV', subtitle: l10n.multiTrack),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FormatTile(title: 'MP4', subtitle: l10n.universalFormat),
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
  const _PlayerPreview();

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;

    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: _border),
        gradient: const RadialGradient(
          center: Alignment(-0.65, 0.12),
          radius: 0.92,
          colors: [
            Color(0xFF6C551D),
            Color(0xFF332A13),
            Color(0xFF080909),
          ],
          stops: [0, 0.40, 1],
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
                const _PlayerBadge('4K HDR', highlighted: true),
                const SizedBox(width: 6),
                const _PlayerBadge('60 FPS'),
                const Spacer(),
                _PlayerBadge(
                  l10n.hardwareAccel,
                  highlighted: true,
                  showDot: true,
                ),
              ],
            ),
          ),
          const PositionedDirectional(
            top: 70,
            start: 0,
            end: 0,
            child: Center(child: _PlaySymbol()),
          ),
          const PositionedDirectional(
            top: 146,
            start: 0,
            end: 0,
            child: Center(child: _ScenePreview()),
          ),
          const PositionedDirectional(
            start: 11,
            end: 11,
            bottom: 10,
            child: _Timeline(),
          ),
        ],
      ),
    );
  }
}

class _PlaySymbol extends StatelessWidget {
  const _PlaySymbol();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFFFED95)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE776), Color(0xFFE6AB23)],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x88FFD84F), blurRadius: 23, spreadRadius: 2),
        ],
      ),
      child: const Center(
        child: Icon(Icons.play_arrow_rounded, size: 44, color: Colors.black),
      ),
    );
  }
}

class _PlayerBadge extends StatelessWidget {
  const _PlayerBadge(
    this.label, {
    this.highlighted = false,
    this.showDot = false,
  });

  final String label;
  final bool highlighted;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: showDot ? const Color(0xFF262014) : const Color(0xFF090909),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: highlighted ? _gold : _border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            const Icon(Icons.circle, size: 9, color: _gold),
            const SizedBox(width: 6),
          ],
          _ArtworkLabel(
            label,
            size: showDot ? 12 : 14,
            color: highlighted ? _gold : _muted,
            weight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}

class _ScenePreview extends StatelessWidget {
  const _ScenePreview();

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;

    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: _panel(radius: 7),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFF101112),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: _border),
            ),
            child: const _ArtworkLabel(
              '01:24',
              size: 10,
              color: _gold,
              weight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 8),
          _ArtworkLabel(l10n.scenePreview, size: 11, color: _muted),
          const SizedBox(width: 3),
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline();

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
                        color: const Color(0xFF37393C),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: _border),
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
                        color: _gold,
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: const [
                          BoxShadow(color: Color(0x66FFD84F), blurRadius: 7),
                        ],
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: thumbLeft,
                    top: 0,
                    width: thumbSize,
                    height: thumbSize,
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        color: _gold,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Color(0x88FFD84F), blurRadius: 6),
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
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _ArtworkLabel('01:24:10', size: 12, color: _muted),
            _ArtworkLabel('02:18:45', size: 12, color: _muted),
          ],
        ),
      ],
    );
  }
}

class _FormatTile extends StatelessWidget {
  const _FormatTile({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: _panel(radius: 9),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ArtworkLabel(title, size: 16, weight: FontWeight.w800),
          const SizedBox(height: 5),
          _ArtworkLabel(subtitle, size: 13, color: _muted),
        ],
      ),
    );
  }
}

class _ArtworkLabel extends StatelessWidget {
  const _ArtworkLabel(
    this.label, {
    required this.size,
    this.color = _white,
    this.weight = FontWeight.w500,
  });

  final String label;
  final double size;
  final Color color;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      maxLines: 1,
      textScaler: TextScaler.noScaling,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: weight,
        height: 1.1,
        decoration: TextDecoration.none,
      ),
    );
  }
}

BoxDecoration _panel({required double radius}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: _border),
    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF242628), Color(0xFF141516)],
    ),
  );
}
