import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';

@lazySingleton
class AppCubit extends Cubit<AppState> {
  final StorageService _storageService;

  AppCubit(this._storageService) : super(const AppState()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final languageCode = await _storageService.getLanguageCode();
    final language = AppLanguage.fromCode(languageCode);
    emit(state.copyWith(language: language));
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
    emit(state.copyWith(oledBlackMode: enabled));
  }
}
