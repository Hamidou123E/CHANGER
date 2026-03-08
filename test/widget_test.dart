import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that we are on the Welcome screen.
    expect(find.text('CONNEXION'), findsOneWidget);
    expect(find.text('INSCRIVEZ-VOUS'), findsOneWidget);
  });
}
