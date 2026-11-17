import 'package:flutter/material.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

const _radius = BorderRadius.all(Radius.circular(21));

class OnDevicePrivacyIllustration extends StatelessWidget {
  const OnDevicePrivacyIllustration({super.key});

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
          height: 240,
          // any child is overflow widget crops it in rounder corner
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: _radius,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colors.surfaceContainerLow,
                colors.surfaceContainerLowest,
              ],
            ),
          ),
          // Container Layering Order (ترتيب طبقات الحاوية):
          // 1. Background (ورا): decoration -> Gradient background
          // 2. Middle (المنتصف): child -> Icons, badges, and text
          // 3. Foreground Overlay (فوق): foregroundDecoration -> Gold border frame
          foregroundDecoration: BoxDecoration(
            borderRadius: _radius,
            border: Border.all(
              color: colors.primaryGold.withValues(alpha: 0.5),
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(-0.76, 0.12),
                      radius: 0.52,
                      colors: [
                        colors.primaryGold.withValues(alpha: 0.35),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0.58, -0.74),
                      radius: 0.58,
                      colors: [
                        colors.primaryGold.withValues(alpha: 0.45),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              const Positioned(
                top: 18,
                left: 0,
                right: 0,
                child: Center(child: _MediaOrbit()),
              ),

              Positioned(
                left: 0,
                right: 0,
                bottom: 14,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 4),
                    _PrivacyPill(
                      icon: Icons.lock_outline_rounded,
                      label: l10n.oneHundredPercentLocal,
                      colors: colors,
                    ),
                    const SizedBox(height: 12),
                    _PrivacyPill(
                      icon: Icons.cloud_off_outlined,
                      label: l10n.onboarding3Feature2Title,
                      textColor: colors.textSecondary,
                      colors: colors,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MediaOrbit extends StatelessWidget {
  const _MediaOrbit();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SizedBox.square(
      dimension: 122,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 114,
            height: 114,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primaryGold.withValues(alpha: 0.45),
              ),
            ),
          ),
          _MediaCircle(
            icon: Icons.folder_special_outlined,
            diameter: 82,
            iconSize: 43,
            glowing: true,
            colors: colors,
          ),
          PositionedDirectional(
            top: 0,
            end: 2,
            child: _MediaCircle(
              icon: Icons.music_note_rounded,
              diameter: 34,
              iconSize: 21,
              colors: colors,
            ),
          ),
          PositionedDirectional(
            bottom: 2,
            start: 0,
            child: _MediaCircle(
              icon: Icons.movie_outlined,
              diameter: 34,
              iconSize: 19,
              colors: colors,
            ),
          ),
        ],
      ),
    );
  }
}

class _MediaCircle extends StatelessWidget {
  const _MediaCircle({
    required this.icon,
    required this.diameter,
    required this.iconSize,
    required this.colors,
    this.glowing = false,
  });

  final IconData icon;
  final double diameter;
  final double iconSize;
  final AppThemeColors colors;
  final bool glowing;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: glowing ? colors.primaryGold : colors.goldAccent,
          width: glowing ? 1 : 1.2,
        ),
        gradient: RadialGradient(
          colors: [
            colors.surfaceContainerLow,
            colors.surfaceContainerLowest,
          ],
        ),
        boxShadow: glowing
            ? [
                BoxShadow(
                  color: colors.primaryGold.withValues(alpha: 0.45),
                  blurRadius: 19,
                  spreadRadius: 4,
                ),
              ]
            : null,
      ),
      child: Icon(icon, size: iconSize, color: colors.primaryGold),
    );
  }
}




class _PrivacyPill extends StatelessWidget {
  const _PrivacyPill({
    required this.icon,
    required this.label,
    required this.colors,
    this.textColor,
  });

  final IconData icon;
  final String label;
  final AppThemeColors colors;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colors.outline.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: colors.primaryGold),
          const SizedBox(width: 6),
          Text(
            label,
            textScaler: TextScaler.noScaling,
            style: TextStyle(
              color: textColor ?? colors.textPrimary,
              fontSize: 13,
              height: 1.1,
              fontWeight: FontWeight.w600,
              letterSpacing: 0,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
