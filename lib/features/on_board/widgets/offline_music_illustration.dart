import 'package:flutter/material.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class OfflineMusicIllustration extends StatelessWidget {
  const OfflineMusicIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = context.appColors;

    return FittedBox(
      fit: BoxFit.contain,
      alignment: Alignment.center,
      child: SizedBox(
        width: 380,
        height: 366,
        child: Stack(
          children: [
            PositionedDirectional(
              top: 12,
              end: 3,
              child: SizedBox(
                width: 250,
                height: 250,
                child: CustomPaint(
                  painter: _VinylPainter(colors: colors),
                ),
              ),
            ),
            PositionedDirectional(
              top: 7,
              start: 10,
              child: _badge(
                text: l10n.offlineMusicBanner,
                colors: colors,
                icon: Icons.cloud_off,
                textColor: colors.primaryGold,
                fontSize: 14,
              ),
            ),
            const PositionedDirectional(
              top: 111,
              start: 8,
              end: 33,
              child: _StorageCard(),
            ),
            PositionedDirectional(
              end: 10,
              bottom: 8,
              child: _badge(
                text: l10n.bitPerfectPlayback,
                colors: colors,
                icon: Icons.headphones,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StorageCard extends StatelessWidget {
  const _StorageCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = context.appColors;

    return Container(
      padding: const EdgeInsets.all(11),
      decoration: _panel(radius: 22, colors: colors),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: _panel(radius: 13, highlighted: true, colors: colors),
                child: Icon(
                  Icons.folder_special,
                  color: colors.primaryGold,
                  size: 25,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label(l10n.deviceStorageLabel, 17, color: colors.textPrimary),
                    const SizedBox(height: 4),
                    _label(l10n.losslessMaster, 12, color: colors.primaryGold),
                  ],
                ),
              ),
              _badge(
                text: 'DSD',
                colors: colors,
                icon: Icons.circle,
                iconSize: 7,
                textColor: colors.primaryGold,
                radius: 9,
              ),
            ],
          ),
          const SizedBox(height: 11),
          _Waveform(colors: colors),
          const SizedBox(height: 12),
          Row(
            children: [
              _badge(
                text: 'FLAC  96kHz/24bit',
                colors: colors,
                highlighted: true,
                textColor: colors.primaryGold,
                radius: 11,
              ),
              const SizedBox(width: 7),
              _badge(
                text: 'MP3',
                colors: colors,
                textColor: colors.textSecondary,
                radius: 9,
              ),
              const SizedBox(width: 7),
              _badge(
                text: 'WAV',
                colors: colors,
                textColor: colors.textSecondary,
                radius: 9,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Waveform extends StatelessWidget {
  const _Waveform({required this.colors});

  final AppThemeColors colors;
  static const _heights = <double>[18, 32, 49, 26, 41, 55, 23, 46, 36, 18, 32, 14];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.fromLTRB(5, 6, 5, 8),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: colors.outline.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final height in _heights)
            Container(
              width: 8,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: colors.primaryGold.withValues(alpha: 0.4)),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: height >= 40
                      ? [colors.primaryGold, colors.goldAccent]
                      : [colors.primaryGold.withValues(alpha: 0.7), colors.primaryGoldDark],
                ),
                boxShadow: height >= 40
                    ? [BoxShadow(color: colors.primaryGold.withValues(alpha: 0.4), blurRadius: 8)]
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}

class _VinylPainter extends CustomPainter {
  const _VinylPainter({required this.colors});

  final AppThemeColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 3;
    final bounds = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = SweepGradient(
          colors: [
            colors.surfaceContainerLowest,
            colors.surfaceContainerLow,
            colors.surfaceContainer,
            colors.surfaceContainerLow,
            colors.surfaceContainerLowest,
          ],
          stops: const [0, 0.22, 0.49, 0.85, 1],
        ).createShader(bounds),
    );

    final groove = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.black.withValues(alpha: 0.4);

    for (double r = radius * 0.37; r < radius - 2; r += 4.3) {
      canvas.drawCircle(center, r, groove);
    }

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = colors.outline.withValues(alpha: 0.3),
    );

    final labelRadius = radius * 0.33;
    canvas.drawCircle(center, labelRadius, Paint()..color = colors.primaryGoldDark);
    canvas.drawCircle(
      center,
      labelRadius - 3,
      Paint()..color = colors.surfaceContainerLow,
    );
    canvas.drawCircle(center, 4, Paint()..color = colors.surfaceContainerLowest);
  }

  @override
  bool shouldRepaint(covariant _VinylPainter oldDelegate) => false;
}

Widget _badge({
  required String text,
  required AppThemeColors colors,
  IconData? icon,
  double iconSize = 17,
  Color? textColor,
  double fontSize = 12,
  double radius = 24,
  bool highlighted = false,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
    decoration: _panel(
      radius: radius,
      highlighted: highlighted,
      mutedBorder: icon == null && !highlighted,
      colors: colors,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: iconSize, color: colors.primaryGold),
          const SizedBox(width: 7),
        ],
        _label(text, fontSize, color: textColor ?? colors.textPrimary),
      ],
    ),
  );
}

Widget _label(String text, double size, {required Color color}) {
  return Text(
    text,
    textScaler: TextScaler.noScaling,
    style: TextStyle(
      color: color,
      fontSize: size,
      fontWeight: FontWeight.w700,
      height: 1.15,
      decoration: TextDecoration.none,
    ),
  );
}

BoxDecoration _panel({
  required double radius,
  required AppThemeColors colors,
  bool highlighted = false,
  bool mutedBorder = false,
}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(
      color: highlighted
          ? colors.primaryGold
          : (mutedBorder
              ? colors.outline.withValues(alpha: 0.2)
              : colors.primaryGold.withValues(alpha: 0.4)),
    ),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: highlighted
          ? [
              colors.primaryGold.withValues(alpha: 0.35),
              colors.surfaceContainerLow,
            ]
          : [
              colors.surfaceContainerLow,
              colors.surfaceContainerLowest,
            ],
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.4),
        blurRadius: 10,
        offset: const Offset(0, 5),
      ),
    ],
  );
}
