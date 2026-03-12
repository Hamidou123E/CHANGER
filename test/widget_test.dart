import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('App launch smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that our app shows the Welcome screen with the "CONNEXION" button.
    expect(find.text('CONNEXION'), findsOneWidget);
    expect(find.text('INSCRIVEZ-VOUS'), findsOneWidget);
  });
}
