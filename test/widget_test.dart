import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // We provide a dummy isDarkMode value as main.dart expects it from SharedPreferences
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that WelcomeScreen is displayed by checking for the "CONNEXION" button
    expect(find.text('CONNEXION'), findsOneWidget);
    expect(find.text('INSCRIVEZ-VOUS'), findsOneWidget);
  });
}
