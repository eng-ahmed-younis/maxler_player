import 'package:flutter/material.dart';

import 'app_theme_colors.dart';
import 'color/app_colors.dart';

final class AppThemes {
  const AppThemes._();

  static ThemeData get light => _buildTheme(
    brightness: Brightness.light,
    background: AppColors.background,
    text: AppColors.textPrimary,
    mutedText: AppColors.textSecondary,
    surface: AppColors.surface,
    border: AppColors.outline,
    buttonBorder: AppColors.outlineVariant,
    colors: AppThemeColorsData.dark,
  );

  static ThemeData get dark => _buildTheme(
    brightness: Brightness.dark,
    background: AppColors.background,
    text: AppColors.textPrimary,
    mutedText: AppColors.textSecondary,
    surface: AppColors.surface,
    border: AppColors.outline,
    buttonBorder: AppColors.outlineVariant,
    colors: AppThemeColorsData.dark,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color background,
    required Color text,
    required Color mutedText,
    required Color surface,
    required Color border,
    required Color buttonBorder,
    required AppThemeColors colors,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primaryGold,
      brightness: brightness,
    ).copyWith(
      primary: AppColors.primaryGold,
      onPrimary: AppColors.background,
      surface: background,
      onSurface: text,
      surfaceContainerHighest: AppColors.surfaceContainerHighest,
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
          borderSide: const BorderSide(
            color: AppColors.primaryGold,
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 17,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          backgroundColor: AppColors.primaryGold,
          foregroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          foregroundColor: AppColors.primaryGold,
          side: BorderSide(color: buttonBorder),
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
        backgroundColor: AppColors.primaryGold,
        foregroundColor: AppColors.background,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surface,
        contentTextStyle: const TextStyle(color: AppColors.textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
    );
  }
}
