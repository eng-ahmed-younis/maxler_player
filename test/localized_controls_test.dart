import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/features/main/widgets/bottom_bar/main_bottom_nav_bar.dart';
import 'package:maxler_player/features/player/widgets/now_playing_controls.dart';

void main() {
  for (final language in ['ar', 'en']) {
    testWidgets('$language controls fit large text and retain their actions', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      int? selected;
      var next = 0;
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(412, 892),
          builder: (_, _) => MaterialApp(
            locale: Locale(language),
            theme: AppThemes.dark(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
            home: Scaffold(
              bottomNavigationBar: MainBottomNavBar(
                onDestinationSelected: (index) => selected = index,
              ),
              body: NowPlayingControls(onNextPressed: () => next++),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = AppLocalizations.of(
        tester.element(find.byType(NowPlayingControls)),
      )!;
      final nextButton = find.byTooltip(l10n.playerNextTrack);
      expect(
        find.descendant(
          of: nextButton,
          matching: find.byIcon(
            language == 'ar'
                ? Icons.skip_previous_rounded
                : Icons.skip_next_rounded,
          ),
        ),
        findsOneWidget,
      );
      await tester.tap(nextButton);
      await tester.tap(find.byKey(const Key('nav_item_3')));
      expect(next, 1);
      expect(selected, 3);
      expect(tester.takeException(), isNull);
    });
  }
}
