import 'package:flutter/material.dart';

// A static utility class containing raw color constants
final class AppColors {
  AppColors._();

  // Core & Surface Colors from YAML
  static const Color surface = Color(0xFF131313);
  static const Color surfaceDim = Color(0xFF131313);
  static const Color surfaceBright = Color(0xFF3a3939);
  static const Color surfaceContainerLowest = Color(0xFF0e0e0e);
  static const Color surfaceContainerLow = Color(0xFF1c1b1b);
  static const Color surfaceContainer = Color(0xFF201f1f);
  static const Color surfaceContainerHigh = Color(0xFF2a2a2a);
  static const Color surfaceContainerHighest = Color(0xFF353534);
  static const Color onSurface = Color(0xFFe5e2e1);
  static const Color onSurfaceVariant = Color(0xFFd0c5af);
  static const Color inverseSurface = Color(0xFFe5e2e1);
  static const Color inverseOnSurface = Color(0xFF313030);
  static const Color outline = Color(0xFF99907c);
  static const Color outlineVariant = Color(0xFF4d4635);
  static const Color surfaceTint = Color(0xFFD4B03F);

  // Primary
  static const Color primary = Color(0xFFB39235);
  static const Color onPrimary = Color(0xFF131313);
  static const Color primaryContainer = Color(0xFFB39235);
  static const Color onPrimaryContainer = Color(0xFF554300);
  static const Color inversePrimary = Color(0xFF664F00);

  // Secondary
  static const Color secondary = Color(0xFFc8c6c5);
  static const Color onSecondary = Color(0xFF303030);
  static const Color secondaryContainer = Color(0xFF474746);
  static const Color onSecondaryContainer = Color(0xFFb7b5b4);

  // Tertiary
  static const Color tertiary = Color(0xFFD8B95E);
  static const Color onTertiary = Color(0xFF3c2f00);
  static const Color tertiaryContainer = Color(0xFFBD9E47);
  static const Color onTertiaryContainer = Color(0xFF544300);

  // Error
  static const Color error = Color(0xFFffb4ab);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000a);
  static const Color onErrorContainer = Color(0xFFffdad6);

  // Fixed
  static const Color primaryFixed = Color(0xFFF2D379);
  static const Color primaryFixedDim = Color(0xFFD4B03F);
  static const Color onPrimaryFixed = Color(0xFF241a00);
  static const Color onPrimaryFixedVariant = Color(0xFF574500);

  static const Color secondaryFixed = Color(0xFFe5e2e1);
  static const Color secondaryFixedDim = Color(0xFFc8c6c5);
  static const Color onSecondaryFixed = Color(0xFF1b1c1c);
  static const Color onSecondaryFixedVariant = Color(0xFF474746);

  static const Color tertiaryFixed = Color(0xFFF2D376);
  static const Color tertiaryFixedDim = Color(0xFFCDB059);
  static const Color onTertiaryFixed = Color(0xFF231b00);
  static const Color onTertiaryFixedVariant = Color(0xFF564500);

  // Background & Variant
  static const Color background = Color(0xFF131313);
  static const Color onBackground = Color(0xFFe5e2e1);
  static const Color surfaceVariant = Color(0xFF353534);

  // Brand / Design System Specific Additions (Softer, Eye-Friendly Gold Palette)
  static const Color primaryGold = Color(0xFFB39235);
  static const Color primaryGoldLight = Color(0xFFC7A543);
  static const Color primaryGoldDark = Color(0xFF8C6D1F);
  static const Color goldAccent = Color(0xFFC4A23D);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFA8A8A8);
  static const Color textDisabled = Color(0xFF666666);
  static const Color divider = Color(0xFF303030);
  static const Color success = Color(0xFF4CAF72);
  static const Color warning = Color(0xFFE0A93A);
  static const Color errorState = Color(0xFFE05A5A);

  // App Layout, Container & Surface Colors
  static const Color miniPlayerBackground = Color(0xFF1B1914);
  static const Color bottomNavBackground = Color(0xFF12110F);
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
}
