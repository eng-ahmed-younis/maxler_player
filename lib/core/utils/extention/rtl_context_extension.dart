import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';

extension RtlContextExtension on BuildContext {
  bool get isRtl {
    try {
      final appState = watch<AppCubit>().state;
      if (appState.language == AppLanguage.arabic) return true;
    } catch (_) {}

    if (Directionality.of(this) == TextDirection.rtl) return true;
    if (Localizations.localeOf(this).languageCode == 'ar') return true;

    return false;
  }
}
