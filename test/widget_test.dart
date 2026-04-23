import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Wait for the app to load.
    await tester.pumpAndSettle();

    // Verify that the 'CONNEXION' button is present.
    expect(find.text('CONNEXION'), findsOneWidget);

    // Verify that the 'INSCRIVEZ-VOUS' button is present.
    expect(find.text('INSCRIVEZ-VOUS'), findsOneWidget);
  });
}
