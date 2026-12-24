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
    final violet = light ? const Color(0xFF6335A8) : const Color(0xFFC6A5FF);
    final teal = light ? const Color(0xFF006B66) : const Color(0xFF69DCC9);
    final coral = light ? const Color(0xFFA1374E) : const Color(0xFFFFA3AF);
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
      miniPlayerBackground: light
          ? const Color(0xFFF6EFFD)
          : const Color(0xFF1C152A),
      cardGradientStart: light
          ? const Color(0xFFDBF6EF)
          : const Color(0xFF143A38),
      cardGradientMid: light
          ? const Color(0xFFE9F6F2)
          : const Color(0xFF182D3A),
      cardGradientEnd: light
          ? const Color(0xFFEFE8FB)
          : const Color(0xFF1C172E),
      audioCardGradientStart: light
          ? const Color(0xFFEDE0FC)
          : const Color(0xFF34204D),
      audioCardGradientMid: light
          ? const Color(0xFFF7E6F4)
          : const Color(0xFF382138),
      audioCardGradientEnd: light
          ? const Color(0xFFFFECEC)
          : const Color(0xFF201725),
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
    final wash = light ? 0.13 : 0.21;
    Color tint(Color accent) =>
        Color.alphaBlend(accent.withValues(alpha: wash), base.surface);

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
      miniPlayerBackground: Color.alphaBlend(
        primary.withValues(alpha: light ? 0.09 : 0.13),
        base.miniPlayerBackground,
      ),
      cardGradientStart: tint(secondary),
      cardGradientMid: tint(primary),
      cardGradientEnd: base.surface,
      audioCardGradientStart: tint(primary),
      audioCardGradientMid: tint(tertiary),
      audioCardGradientEnd: base.surface,
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppThemeColors base,
    required AppPalette palette,
  }) {
    final light = brightness == Brightness.light;
    final classic = palette == AppPalette.classic;
    final colors = switch (palette) {
      AppPalette.classic => base,
      AppPalette.prism => _prismColors(base, light),
      AppPalette.aurora => _tintedColors(
        base,
        light,
        light ? const Color(0xFF2456A3) : const Color(0xFF9FC5FF),
        light ? const Color(0xFF1D6453) : const Color(0xFF89E4BE),
        light ? const Color(0xFF62458E) : const Color(0xFFD8BEFF),
      ),
      AppPalette.mosaic => _tintedColors(
        base,
        light,
        light ? const Color(0xFF9A2F47) : const Color(0xFFFF96AC),
        light ? const Color(0xFF1C50A2) : const Color(0xFF8BB5FF),
        light ? const Color(0xFF755000) : const Color(0xFFFFCF5E),
      ),
      AppPalette.sunset => _tintedColors(
        base,
        light,
        light ? const Color(0xFF9D3D1C) : const Color(0xFFFFA36F),
        light ? const Color(0xFF963B65) : const Color(0xFFF5A7CA),
        light ? const Color(0xFF795000) : const Color(0xFFF6D37D),
      ),
    };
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
          surfaceContainerHighest: colors.surfaceContainerHighest,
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
