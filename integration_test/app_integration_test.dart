import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:maxler_player/app/maxler_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-End App Integration Test', () {
    testWidgets('App starts successfully and renders MaxlerApplication', (tester) async {
      // Pump the main application widget
      await tester.pumpWidget(const MaxlerApplication());
      await tester.pumpAndSettle();

      // Verify that the application widget is present on screen
      expect(find.byType(MaxlerApplication), findsOneWidget);
    });
  });
}
