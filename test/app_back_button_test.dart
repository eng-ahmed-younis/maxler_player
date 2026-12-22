import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/widgets/app_back_button.dart';

void main() {
  Widget buildTestableWidget({required Widget child, TextDirection textDirection = TextDirection.ltr}) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, _) => MaterialApp(
        theme: ThemeData.dark().copyWith(
          extensions: [AppThemeColorsData.dark],
        ),
        home: Directionality(
          textDirection: textDirection,
          child: Scaffold(
            appBar: AppBar(
              leading: child,
            ),
            body: const Center(child: Text('Test Screen')),
          ),
        ),
      ),
    );
  }

  group('AppBackButton Regression Tests', () {
    testWidgets('Renders back button icon in LTR layout', (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget(
        child: const AppBackButton(),
        textDirection: TextDirection.ltr,
      ));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    });

    testWidgets('Renders forward arrow icon in RTL layout for back navigation', (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget(
        child: const AppBackButton(),
        textDirection: TextDirection.rtl,
      ));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.arrow_forward_rounded), findsOneWidget);
    });

    testWidgets('Pops route when tapped', (WidgetTester tester) async {
      bool popped = false;

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp(
            theme: ThemeData.dark().copyWith(
              extensions: [AppThemeColorsData.dark],
            ),
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Scaffold(
                          appBar: AppBar(
                            leading: AppBackButton(
                              onPressed: () {
                                popped = true;
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  child: const Text('Open Detail'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Detail'));
      await tester.pumpAndSettle();

      expect(find.byType(AppBackButton), findsOneWidget);

      await tester.tap(find.byType(AppBackButton));
      await tester.pumpAndSettle();

      expect(popped, isTrue);
      expect(find.text('Open Detail'), findsOneWidget);
    });
  });
}
