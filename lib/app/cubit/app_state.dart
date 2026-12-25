import 'package:flutter/material.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';
import 'package:maxler_player/core/theme/app_palette.dart';

final class AppState {
  final AppLanguage language;
  final ThemeMode themeMode;
  final AppPalette palette;
  final bool oledBlackMode;

  const AppState({
    this.language = AppLanguage.english,
    this.themeMode = ThemeMode.system,
    this.palette = AppPalette.classic,
    this.oledBlackMode = true,
  });

  Locale get locale => language.locale;

  AppState copyWith({
    AppLanguage? language,
    ThemeMode? themeMode,
    AppPalette? palette,
    bool? oledBlackMode,
  }) {
    return AppState(
      language: language ?? this.language,
      themeMode: themeMode ?? this.themeMode,
      palette: palette ?? this.palette,
      oledBlackMode: oledBlackMode ?? this.oledBlackMode,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppState &&
          runtimeType == other.runtimeType &&
          language == other.language &&
          themeMode == other.themeMode &&
          palette == other.palette &&
          oledBlackMode == other.oledBlackMode;

  @override
  int get hashCode => Object.hash(language, themeMode, palette, oledBlackMode);
}
