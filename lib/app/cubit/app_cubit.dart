import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/theme/app_palette.dart';

@lazySingleton
class AppCubit extends Cubit<AppState> {
  final StorageService _storageService;

  AppCubit(this._storageService) : super(const AppState()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final languageCode = await _storageService.getLanguageCode();
    final language = AppLanguage.fromCode(languageCode);

    final themeModeStr = await _storageService.getThemeMode();
    final themeMode = _parseThemeMode(themeModeStr);
    final storedPalette = await _storageService.getString(
      LocalStorageKeys.themePaletteKey,
    );
    final palette = AppPalette.values.firstWhere(
      (palette) => palette.name == storedPalette,
      orElse: () => AppPalette.classic,
    );

    final oledBlack =
        await _storageService.getBool(LocalStorageKeys.oledBlackModeKey) ??
        true;

    emit(
      state.copyWith(
        language: language,
        themeMode: themeMode,
        palette: palette,
        oledBlackMode: oledBlack,
      ),
    );
  }

  ThemeMode _parseThemeMode(String mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    await _storageService.setLanguageCode(language.code);
    emit(state.copyWith(language: language));
  }

  Future<void> setLanguageCode(String languageCode) async {
    final language = AppLanguage.fromCode(languageCode);
    await _storageService.setLanguageCode(language.code);
    emit(state.copyWith(language: language));
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    await _storageService.setThemeMode(themeMode.name);
    emit(state.copyWith(themeMode: themeMode));
  }

  Future<void> setOledBlack(bool enabled) async {
    await _storageService.setBool(LocalStorageKeys.oledBlackModeKey, enabled);
    emit(state.copyWith(oledBlackMode: enabled));
  }

  Future<void> setPalette(AppPalette palette) async {
    await _storageService.setString(
      LocalStorageKeys.themePaletteKey,
      palette.name,
    );
    emit(state.copyWith(palette: palette));
  }
}
