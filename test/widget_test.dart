import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that we are on the Welcome screen.
    // The Welcome screen has "CONNEXION" and "INSCRIRE-VOUS" buttons.
    expect(find.text('CONNEXION'), findsOneWidget);
    expect(find.text('INSCRIRE-VOUS'), findsNothing); // It's "INSCRIBEZ-VOUS" in login_signup_btn.dart
    expect(find.text('INSCRIVEZ-VOUS'), findsOneWidget);
  });
}
