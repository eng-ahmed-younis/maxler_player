import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/theme/app_palette.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/features/settings/settings_screen.dart';
import 'package:mocktail/mocktail.dart';

class _Storage extends Mock implements StorageService {}

void main() {
  testWidgets('Settings previews a palette before applying or saving it', (
    tester,
  ) async {
    final storage = _Storage();
    const key = LocalStorageKeys.themePaletteKey;
    when(storage.getLanguageCode).thenAnswer((_) async => null);
    when(storage.getThemeMode).thenAnswer((_) async => 'light');
    when(() => storage.getBool(LocalStorageKeys.oledBlackModeKey))
        .thenAnswer((_) async => true);
    when(() => storage.getString(key)).thenAnswer((_) async => null);
    when(() => storage.setString(key, AppPalette.aurora.name))
        .thenAnswer((_) async {});
    final cubit = AppCubit(storage);
    addTearDown(cubit.close);

    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: ScreenUtilInit(
          designSize: const Size(412, 892),
          builder: (_, _) => BlocBuilder<AppCubit, AppState>(
            builder: (_, state) => MaterialApp(
              theme: AppThemes.lightFor(state.palette),
              locale: const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const Scaffold(body: SettingsScreen()),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final openPreview = find.widgetWithText(TextButton, 'Preview');
    await tester.ensureVisible(openPreview);
    await tester.tap(openPreview);
    await tester.pumpAndSettle();

    final apply = find.widgetWithText(FilledButton, 'Apply');
    expect(tester.widget<FilledButton>(apply).onPressed, isNull);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Aurora'));
    await tester.pumpAndSettle();
    final sample = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    final aurora = AppThemes.lightFor(AppPalette.aurora);
    expect(sample.color, aurora.colorScheme.secondary);
    final preview = tester.widget<DecoratedBox>(
      find.byKey(const ValueKey('palette-preview-surface')),
    );
    expect(
      (preview.decoration as BoxDecoration).color,
      aurora.scaffoldBackgroundColor,
    );
    expect(cubit.state.palette, AppPalette.classic);
    verifyNever(() => storage.setString(key, any()));

    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();
    expect(cubit.state.palette, AppPalette.classic);
    verifyNever(() => storage.setString(key, any()));

    await tester.tap(openPreview);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Aurora'));
    await tester.pumpAndSettle();
    await tester.tap(apply);
    await tester.pumpAndSettle();

    verify(() => storage.setString(key, AppPalette.aurora.name)).called(1);
    expect(cubit.state.palette, AppPalette.aurora);
  });

  test('colored palettes have distinct accents in both brightness modes', () {
    for (final brightness in Brightness.values) {
      final selectedPrimaries = <Color>{};
      final selectedSurfaces = <Color>{};
      final selectedNavigationBars = <Color>{};
      for (final palette in AppPalette.values) {
        final theme = brightness == Brightness.light
            ? AppThemes.lightFor(palette)
            : AppThemes.dark(true, palette);
        final scheme = theme.colorScheme;
        final button = theme.filledButtonTheme.style!;
        final foreground = button.foregroundColor!.resolve({})!;
        final background = button.backgroundColor!.resolve({})!;
        final luminances = [
          foreground.computeLuminance(),
          background.computeLuminance(),
        ]..sort();
        expect(
          (luminances.last + 0.05) / (luminances.first + 0.05),
          greaterThanOrEqualTo(4.5),
          reason: '${palette.name} ${brightness.name}',
        );
        expect(
          selectedPrimaries.add(scheme.primary),
          isTrue,
          reason: palette.name,
        );
        if (brightness == Brightness.dark) {
          expect(theme.scaffoldBackgroundColor, Colors.black);
        }
        if (palette == AppPalette.classic) continue;

        final colors = theme.extension<AppThemeColors>()!;
        expect({
          scheme.primary,
          scheme.secondary,
          scheme.tertiary,
        }, hasLength(3));
        expect(colors.primaryGold, scheme.primary);
        expect(colors.cardGradientStart, isNot(colors.audioCardGradientStart));
        expect(
          selectedSurfaces.add(colors.surface),
          isTrue,
          reason: palette.name,
        );
        expect(
          selectedNavigationBars.add(colors.bottomNavBackground),
          isTrue,
          reason: palette.name,
        );
      }
    }
  });

  test(
    'cubit saves and restores a palette independently of brightness',
    () async {
      final storage = _Storage();
      const key = LocalStorageKeys.themePaletteKey;
      String? saved;
      when(storage.getLanguageCode).thenAnswer((_) async => null);
      when(storage.getThemeMode).thenAnswer((_) async => 'light');
      when(() => storage.getBool(LocalStorageKeys.oledBlackModeKey))
          .thenAnswer((_) async => true);
      when(() => storage.getString(key)).thenAnswer((_) async => saved);
      when(() => storage.setString(key, AppPalette.mosaic.name))
          .thenAnswer((_) async => saved = AppPalette.mosaic.name);

      final initial = AppCubit(storage);
      addTearDown(initial.close);
      await initial.stream.first;
      expect(initial.state.palette, AppPalette.classic);
      await initial.setPalette(AppPalette.mosaic);
      expect(initial.state.themeMode, ThemeMode.light);
      expect(initial.state.palette, AppPalette.mosaic);

      final reopened = AppCubit(storage);
      addTearDown(reopened.close);
      final restored = await reopened.stream.first;
      expect(restored.palette, AppPalette.mosaic);
      expect(restored.themeMode, ThemeMode.light);
    },
  );
}
