import 'package:flutter/material.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';

const _gold = Color(0xFFFFD84F);
const _white = Color(0xFFF5F5F5);
const _muted = Color(0xFFC5C5C5);
const _goldBorder = Color(0xFF8B732E);
const _grayBorder = Color(0xFF444444);

class OfflineMusicIllustration extends StatelessWidget {
  const OfflineMusicIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;

    return FittedBox(
      fit: BoxFit.contain,
      alignment: Alignment.center,
      // These are design dimensions, not screen dimensions.
      child: SizedBox(
        width: 380,
        height: 366,
        child: Stack(
          children: [
            const PositionedDirectional(
              top: 12,
              end: 3,
              child: SizedBox(
                width: 250,
                height: 250,
                child: CustomPaint(painter: _VinylPainter()),
              ),
            ),
            PositionedDirectional(
              top: 7,
              start: 10,
              child: _badge(
                l10n.offlineMusicBanner,
                icon: Icons.cloud_off,
                textColor: _gold,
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
                l10n.bitPerfectPlayback,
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

    return Container(
      padding: const EdgeInsets.all(11),
      decoration: _panel(radius: 22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: _panel(radius: 13, highlighted: true),
                child: const Icon(
                  Icons.folder_special,
                  color: _gold,
                  size: 25,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label(l10n.deviceStorageLabel, 17),
                    const SizedBox(height: 4),
                    _label(l10n.losslessMaster, 12, color: _gold),
                  ],
                ),
              ),
              _badge(
                'DSD',
                icon: Icons.circle,
                iconSize: 7,
                textColor: _gold,
                radius: 9,
              ),
            ],
          ),
          const SizedBox(height: 11),
          const _Waveform(),
          const SizedBox(height: 12),
          Row(
            children: [
              _badge(
                'FLAC  96kHz/24bit',
                highlighted: true,
                textColor: _gold,
                radius: 11,
              ),
              const SizedBox(width: 7),
              _badge('MP3', textColor: _muted, radius: 9),
              const SizedBox(width: 7),
              _badge('WAV', textColor: _muted, radius: 9),
            ],
          ),
        ],
      ),
    );
  }
}

class _Waveform extends StatelessWidget {
  const _Waveform();

  static const _heights = <double>[18, 32, 49, 26, 41, 55, 23, 46, 36, 18, 32, 14];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.fromLTRB(5, 6, 5, 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _grayBorder),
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
                border: Border.all(color: const Color(0x66FFF0A0)),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: height >= 40
                      ? const [Color(0xFFFFEA81), Color(0xFFF3B925)]
                      : const [Color(0xFFE8BD46), Color(0xFF8D661B)],
                ),
                boxShadow: height >= 40
                    ? const [BoxShadow(color: Color(0x66FFC83D), blurRadius: 8)]
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}

class _VinylPainter extends CustomPainter {
  const _VinylPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 3;
    final bounds = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = const SweepGradient(
          colors: [
            Color(0xFF131313),
            Color(0xFF252525),
            Color(0xFF111111),
            Color(0xFF3B3B3B),
            Color(0xFF131313),
          ],
          stops: [0, 0.22, 0.49, 0.85, 1],
        ).createShader(bounds),
    );

    final groove = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = const Color(0x66000000);

    for (double r = radius * 0.37; r < radius - 2; r += 4.3) {
      canvas.drawCircle(center, r, groove);
    }

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = _grayBorder,
    );

    final labelRadius = radius * 0.33;
    canvas.drawCircle(center, labelRadius, Paint()..color = _goldBorder);
    canvas.drawCircle(
      center,
      labelRadius - 3,
      Paint()..color = const Color(0xFF202020),
    );
    canvas.drawCircle(center, 4, Paint()..color = const Color(0xFF0B0B0B));
  }

  @override
  bool shouldRepaint(covariant _VinylPainter oldDelegate) => false;
}

Widget _badge(
  String text, {
  IconData? icon,
  double iconSize = 17,
  Color textColor = _white,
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
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: iconSize, color: _gold),
          const SizedBox(width: 7),
        ],
        _label(text, fontSize, color: textColor),
      ],
    ),
  );
}

Widget _label(String text, double size, {Color color = _white}) {
  return Text(
    text,
    // Keep the artwork labels proportional as the whole illustration scales.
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
  bool highlighted = false,
  bool mutedBorder = false,
}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(
      color: highlighted ? _gold : (mutedBorder ? _grayBorder : _goldBorder),
    ),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: highlighted
          ? const [Color(0xFF57430F), Color(0xFF29200C)]
          : const [Color(0xFF242424), Color(0xFF101010)],
    ),
    boxShadow: const [
      BoxShadow(color: Color(0x66000000), blurRadius: 10, offset: Offset(0, 5)),
    ],
  );
}
