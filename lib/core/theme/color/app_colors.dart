import 'package:flutter/material.dart';

// A static utility class containing raw color constants
final class AppColors {
  AppColors._();

  // Core & Surface Colors from YAML (Dark - Pure Neutral Charcoal)
  static const Color surface = Color(0xFF121212);
  static const Color surfaceDim = Color(0xFF121212);
  static const Color surfaceBright = Color(0xFF2A2A2A);
  static const Color surfaceContainerLowest = Color(0xFF0A0A0A);
  static const Color surfaceContainerLow = Color(0xFF181818);
  static const Color surfaceContainer = Color(0xFF222222);
  static const Color surfaceContainerHigh = Color(0xFF2C2C2C);
  static const Color surfaceContainerHighest = Color(0xFF383838);
  static const Color onSurface = Color(0xFFF1F1F1);
  static const Color onSurfaceVariant = Color(0xFFB3B3B3);
  static const Color inverseSurface = Color(0xFFF1F1F1);
  static const Color inverseOnSurface = Color(0xFF121212);
  static const Color outline = Color(0xFF3E3E3E);
  static const Color outlineVariant = Color(0xFF2A2A2A);
  static const Color surfaceTint = Color(0xFFB39235);

  // Primary (Luxury Satin Champagne Gold #B39235)
  static const Color primary = Color(0xFFB39235);
  static const Color onPrimary = Color(0xFF000000);
  static const Color primaryContainer = Color(0xFFB39235);
  static const Color onPrimaryContainer = Color(0xFF231A05);
  static const Color inversePrimary = Color(0xFF8E7224);

  // Secondary
  static const Color secondary = Color(0xFFc8c6c5);
  static const Color onSecondary = Color(0xFF303030);
  static const Color secondaryContainer = Color(0xFF474746);
  static const Color onSecondaryContainer = Color(0xFFb7b5b4);

  // Tertiary (Luminous Warm Gold Accent)
  static const Color tertiary = Color(0xFFC9A84C);
  static const Color onTertiary = Color(0xFF000000);
  static const Color tertiaryContainer = Color(0xFFD9B75F);
  static const Color onTertiaryContainer = Color(0xFF231A05);

  // Error
  static const Color error = Color(0xFFffb4ab);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000a);
  static const Color onErrorContainer = Color(0xFFffdad6);

  // Fixed
  static const Color primaryFixed = Color(0xFFD9B75F);
  static const Color primaryFixedDim = Color(0xFFB39235);
  static const Color onPrimaryFixed = Color(0xFF231A05);
  static const Color onPrimaryFixedVariant = Color(0xFF594513);

  static const Color secondaryFixed = Color(0xFFe5e2e1);
  static const Color secondaryFixedDim = Color(0xFFc8c6c5);
  static const Color onSecondaryFixed = Color(0xFF1b1c1c);
  static const Color onSecondaryFixedVariant = Color(0xFF474746);

  static const Color tertiaryFixed = Color(0xFFE8CA7C);
  static const Color tertiaryFixedDim = Color(0xFFC9A84C);
  static const Color onTertiaryFixed = Color(0xFF231A05);
  static const Color onTertiaryFixedVariant = Color(0xFF594513);

  // Background & Variant
  static const Color background = Color(0xFF121212);
  static const Color onBackground = Color(0xFFF1F1F1);
  static const Color surfaceVariant = Color(0xFF282828);

  // Brand / Design System Specific Additions (Luxury Satin Champagne Gold #B39235)
  static const Color primaryGold = Color(0xFFB39235);
  static const Color primaryGoldLight = Color(0xFFC9A84C);
  static const Color primaryGoldDark = Color(0xFF8E7224);
  static const Color goldAccent = Color(0xFFD9B75F);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFA8A8A8);
  static const Color textDisabled = Color(0xFF666666);
  static const Color divider = Color(0xFF282828);
  static const Color success = Color(0xFF4CAF72);
  static const Color warning = Color(0xFFE0A93A);
  static const Color errorState = Color(0xFFE05A5A);

  // Modern Accent Colors
  static const Color modernIndigo = Color(0xFF6366F1);
  static const Color cyberTeal = Color(0xFF06B6D4);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color vibrantPurple = Color(0xFF8B5CF6);

  // App Layout, Container & Surface Colors
  static const Color miniPlayerBackground = Color(0xFF181818);
  static const Color bottomNavBackground = Color(0xFF121212);
  static const Color indicatorInactive = Color(0xFF4A4A4A);
  static const Color textMutedLight = Color(0xFFE7E4E4);

  // Background Gradient Colors
  static const Color gradientStart = Color(0xFF221E13);
  static const Color gradientMid = Color(0xFF151411);
  static const Color gradientEnd = Color(0xFF0F0F0F);

  // Card & Avatar Gradient Colors
  static const Color cardGradientStart = Color(0xFF2C271D);
  static const Color cardGradientMid = Color(0xFF1B1914);
  static const Color cardGradientEnd = Color(0xFF100F0D);

  static const Color audioCardGradientStart = Color(0xFF231F19);
  static const Color audioCardGradientMid = Color(0xFF141311);
  static const Color audioCardGradientEnd = Color(0xFF0C0B0A);

  static const Color avatarGradientStart = Color(0xFF332B1C);
  static const Color avatarGradientMid = Color(0xFF1E1A13);
  static const Color avatarGradientEnd = Color(0xFF12110E);

  // ==================== PROPER LIGHT THEME COLORS ====================
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceDim = Color(0xFFF1F3F5);
  static const Color lightSurfaceBright = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFF8F9FA);
  static const Color lightSurfaceContainer = Color(0xFFF1F3F5);
  static const Color lightSurfaceContainerHigh = Color(0xFFE9ECEF);
  static const Color lightSurfaceContainerHighest = Color(0xFFDEE2E6);
  static const Color lightOnSurface = Color(0xFF111315);
  static const Color lightOnSurfaceVariant = Color(0xFF44474F);
  static const Color lightInverseSurface = Color(0xFF2F3033);
  static const Color lightInverseOnSurface = Color(0xFFF2F0F4);
  static const Color lightOutline = Color(0xFF74777F);
  static const Color lightOutlineVariant = Color(0xFFC4C7C5);
  static const Color lightSurfaceTint = Color(0xFF9E7E24);

  static const Color lightPrimary = Color(0xFF9E7E24);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFF3EAE0);
  static const Color lightOnPrimaryContainer = Color(0xFF332700);
  static const Color lightInversePrimary = Color(0xFFE1C36B);

  static const Color lightSecondary = Color(0xFF5E5E62);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFE2E2E6);
  static const Color lightOnSecondaryContainer = Color(0xFF1A1A1E);

  static const Color lightTertiary = Color(0xFF795900);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);
  static const Color lightTertiaryContainer = Color(0xFFFFDEAC);
  static const Color lightOnTertiaryContainer = Color(0xFF261A00);

  static const Color lightError = Color(0xFFBA1A1A);
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color lightErrorContainer = Color(0xFFFFDAD6);
  static const Color lightOnErrorContainer = Color(0xFF410002);

  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color lightOnBackground = Color(0xFF111315);
  static const Color lightSurfaceVariant = Color(0xFFE1E2EC);

  static const Color lightTextPrimary = Color(0xFF111315);
  static const Color lightTextSecondary = Color(0xFF5E6266);
  static const Color lightTextDisabled = Color(0xFF9E9E9E);
  static const Color lightDivider = Color(0xFFE2E8F0);

  static const Color lightMiniPlayerBackground = Color(0xFFF1F3F5);
  static const Color lightBottomNavBackground = Color(0xFFFFFFFF);
  static const Color lightIndicatorInactive = Color(0xFFD4D4D8);
  static const Color lightTextMutedLight = Color(0xFF4A4E53);

  static const Color lightGradientStart = Color(0xFFFFFDF8);
  static const Color lightGradientMid = Color(0xFFF7F4EC);
  static const Color lightGradientEnd = Color(0xFFEFECE4);

  static const Color lightCardGradientStart = Color(0xFFFFFBF2);
  static const Color lightCardGradientMid = Color(0xFFF4EFE6);
  static const Color lightCardGradientEnd = Color(0xFFEAE5DC);

  static const Color lightAudioCardGradientStart = Color(0xFFFAF7EE);
  static const Color lightAudioCardGradientMid = Color(0xFFEFECE4);
  static const Color lightAudioCardGradientEnd = Color(0xFFE4E0D8);

  static const Color lightAvatarGradientStart = Color(0xFFFDF7EC);
  static const Color lightAvatarGradientMid = Color(0xFFF4EEDF);
  static const Color lightAvatarGradientEnd = Color(0xFFEBE5D7);
}
