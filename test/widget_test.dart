import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';
import 'package:projet_evenements/screens/Welcome/welcome_screen.dart';

void main() {
  testWidgets('App launch smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that the WelcomeScreen is displayed.
    expect(find.byType(WelcomeScreen), findsOneWidget);
  });
}
