import 'package:flutter/material.dart';

import 'app_theme_colors.dart';
import 'app_palette.dart';
import 'color/app_colors.dart';

final class AppThemes {
  const AppThemes._();

  static ThemeData get light => lightFor(AppPalette.classic);

  static ThemeData lightFor(AppPalette palette) => _buildTheme(
    brightness: Brightness.light,
    base: AppThemeColorsData.light,
    palette: palette,
  );

  static ThemeData dark([
    bool oledBlack = true,
    AppPalette palette = AppPalette.classic,
  ]) {
    final bg = oledBlack ? const Color(0xFF000000) : AppColors.background;
    final surf = oledBlack ? const Color(0xFF0D0D0D) : AppColors.surface;
    final surfContainerLow = oledBlack
        ? const Color(0xFF141414)
        : AppColors.surfaceContainerLow;

    return _buildTheme(
      brightness: Brightness.dark,
      palette: palette,
      base: AppThemeColorsData.dark.copyWith(
        background: bg,
        surface: surf,
        surfaceContainerLow: surfContainerLow,
        miniPlayerBackground: oledBlack
            ? const Color(0xFF121212)
            : AppColors.miniPlayerBackground,
        bottomNavBackground: oledBlack
            ? const Color(0xFF050505)
            : AppColors.bottomNavBackground,
      ),
    );
  }

  static AppThemeColors _prismColors(AppThemeColors base, bool light) {
    final violet = light ? const Color(0xFF664D8A) : const Color(0xFFB49BCF);
    final teal = light ? const Color(0xFF3B685F) : const Color(0xFF8AB8AC);
    final coral = light ? const Color(0xFF8E5360) : const Color(0xFFCD9BA5);
    final foreground = light ? Colors.white : const Color(0xFF211435);

    return base.copyWith(
      primary: violet,
      onPrimary: foreground,
      secondary: teal,
      onSecondary: light ? Colors.white : const Color(0xFF00201D),
      tertiary: coral,
      onTertiary: light ? Colors.white : const Color(0xFF3C0A17),
      surfaceTint: violet,
      primaryGold: violet,
      primaryGoldLight: teal,
      primaryGoldDark: light
          ? const Color(0xFF4D248B)
          : const Color(0xFF9A75D9),
      goldAccent: coral,
    );
  }

  static AppThemeColors _tintedColors(
    AppThemeColors base,
    bool light,
    Color primary,
    Color secondary,
    Color tertiary,
  ) {
    final foreground = light ? Colors.white : const Color(0xFF121212);
    return base.copyWith(
      primary: primary,
      onPrimary: foreground,
      secondary: secondary,
      onSecondary: foreground,
      tertiary: tertiary,
      onTertiary: foreground,
      surfaceTint: primary,
      primaryGold: primary,
      primaryGoldLight: secondary,
      primaryGoldDark: primary,
      goldAccent: tertiary,
    );
  }

  // Each palette gives its surfaces a different undertone as well as accents.
  static AppThemeColors _paletteSurfaces(
    AppThemeColors colors,
    AppPalette palette,
    bool light,
  ) {
    final (canvas, surface, navigation) = switch (palette) {
      AppPalette.classic => (
        colors.background,
        colors.surface,
        colors.bottomNavBackground,
      ),
      AppPalette.prism =>
        light
            ? (
                const Color(0xFFF0EEF3),
                const Color(0xFFF5F3F7),
                const Color(0xFFEAE6EF),
              )
            : (
                const Color(0xFF161419),
                const Color(0xFF201C25),
                const Color(0xFF1B1821),
              ),
      AppPalette.aurora =>
        light
            ? (
                const Color(0xFFECF0F0),
                const Color(0xFFF2F5F4),
                const Color(0xFFE5EBEB),
              )
            : (
                const Color(0xFF12171A),
                const Color(0xFF1A2226),
                const Color(0xFF171F22),
              ),
      AppPalette.mosaic =>
        light
            ? (
                const Color(0xFFF2EDED),
                const Color(0xFFF6F1F0),
                const Color(0xFFEDE5E9),
              )
            : (
                const Color(0xFF191517),
                const Color(0xFF241D22),
                const Color(0xFF201A20),
              ),
      AppPalette.sunset =>
        light
            ? (
                const Color(0xFFF2ECE4),
                const Color(0xFFF6F0E8),
                const Color(0xFFEFE6DB),
              )
            : (
                const Color(0xFF1B1614),
                const Color(0xFF27201C),
                const Color(0xFF221B17),
              ),
    };

    Color tint(Color base, Color accent, double amount) =>
        Color.alphaBlend(accent.withValues(alpha: amount), base);

    final background = colors.background == Colors.black
        ? Colors.black
        : canvas;
    final accent = colors.primary;
    final outline = tint(colors.outline, accent, 0.24);
    final outlineVariant = tint(colors.outlineVariant, colors.secondary, 0.22);
    return colors.copyWith(
      background: background,
      surface: surface,
      surfaceDim: canvas,
      surfaceBright: tint(surface, accent, 0.10),
      surfaceContainerLowest: canvas,
      surfaceContainerLow: tint(surface, accent, 0.06),
      surfaceContainer: tint(surface, accent, 0.10),
      surfaceContainerHigh: tint(surface, colors.secondary, 0.08),
      surfaceContainerHighest: tint(surface, colors.tertiary, 0.09),
      surfaceVariant: tint(surface, colors.secondary, 0.07),
      outline: outline,
      outlineVariant: outlineVariant,
      divider: outlineVariant,
      bottomNavBackground: navigation,
      miniPlayerBackground: tint(surface, colors.tertiary, light ? 0.05 : 0.08),
      gradientStart: tint(canvas, accent, light ? 0.05 : 0.08),
      gradientMid: canvas,
      gradientEnd: tint(canvas, colors.secondary, light ? 0.05 : 0.07),
      cardGradientStart: tint(surface, colors.secondary, light ? 0.07 : 0.11),
      cardGradientMid: tint(surface, accent, 0.05),
      cardGradientEnd: surface,
      audioCardGradientStart: tint(surface, accent, light ? 0.07 : 0.11),
      audioCardGradientMid: tint(surface, colors.tertiary, 0.05),
      audioCardGradientEnd: surface,
      avatarGradientStart: tint(surface, accent, 0.24),
      avatarGradientMid: tint(surface, colors.tertiary, 0.16),
      avatarGradientEnd: surface,
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppThemeColors base,
    required AppPalette palette,
  }) {
    final light = brightness == Brightness.light;
    final classic = palette == AppPalette.classic;
    final accents = switch (palette) {
      AppPalette.classic => base,
      AppPalette.prism => _prismColors(base, light),
      AppPalette.aurora => _tintedColors(
        base,
        light,
        light ? const Color(0xFF47618A) : const Color(0xFF9BB2CF),
        light ? const Color(0xFF3D665B) : const Color(0xFF93B9AA),
        light ? const Color(0xFF685786) : const Color(0xFFB6A8CB),
      ),
      AppPalette.mosaic => _tintedColors(
        base,
        light,
        light ? const Color(0xFF875162) : const Color(0xFFC69BA9),
        light ? const Color(0xFF465D87) : const Color(0xFF96AACB),
        light ? const Color(0xFF785C36) : const Color(0xFFCDB181),
      ),
      AppPalette.sunset => _tintedColors(
        base,
        light,
        light ? const Color(0xFF8E563D) : const Color(0xFFCDA386),
        light ? const Color(0xFF83536C) : const Color(0xFFC8A0B3),
        light ? const Color(0xFF755D36) : const Color(0xFFCBB588),
      ),
    };
    final colors = classic
        ? accents
        : _paletteSurfaces(accents, palette, light);
    final background = colors.background;
    final surface = colors.surface;
    final text = colors.textPrimary;
    final mutedText = colors.textSecondary;
    final border = colors.outline;
    final primaryButtonForeground = !classic
        ? colors.onPrimary
        : light
        ? Colors.white
        : AppColors.background;
    final scheme =
        ColorScheme.fromSeed(
          seedColor: colors.primaryGold,
          brightness: brightness,
        ).copyWith(
          primary: colors.primaryGold,
          onPrimary: primaryButtonForeground,
          secondary: classic ? null : colors.secondary,
          onSecondary: classic ? null : colors.onSecondary,
          tertiary: classic ? null : colors.tertiary,
          onTertiary: classic ? null : colors.onTertiary,
          surface: surface,
          onSurface: text,
          surfaceDim: classic ? null : colors.surfaceDim,
          surfaceBright: classic ? null : colors.surfaceBright,
          surfaceContainerLowest: classic
              ? null
              : colors.surfaceContainerLowest,
          surfaceContainerLow: classic ? null : colors.surfaceContainerLow,
          surfaceContainer: classic ? null : colors.surfaceContainer,
          surfaceContainerHigh: classic ? null : colors.surfaceContainerHigh,
          surfaceContainerHighest: colors.surfaceContainerHighest,
          outline: classic ? null : colors.outline,
          outlineVariant: classic ? null : colors.outlineVariant,
          error: AppColors.errorState,
        );

    final textTheme = ThemeData(brightness: brightness).textTheme
        .apply(bodyColor: text, displayColor: text)
        .copyWith(
          bodySmall: TextStyle(color: mutedText),
          labelSmall: TextStyle(color: mutedText),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      extensions: <ThemeExtension<dynamic>>[colors],
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.primaryGold, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 17,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          backgroundColor: colors.primaryGold,
          foregroundColor: primaryButtonForeground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: light
              ? (classic ? const Color(0xFF765C24) : colors.primaryGold)
              : Color.alphaBlend(
                  colors.primaryGold.withValues(alpha: 0.20),
                  colors.surface,
                ),
          foregroundColor: light ? Colors.white : colors.primaryGold,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          foregroundColor: colors.primaryGold,
          side: BorderSide(color: colors.outlineVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: border),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.primaryGold,
        foregroundColor: primaryButtonForeground,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surface,
        contentTextStyle: TextStyle(color: text),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
    );
  }
}
