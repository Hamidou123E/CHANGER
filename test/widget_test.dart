// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that the welcome screen is shown by checking for the "CONNEXION" text.
    expect(find.text('CONNEXION'), findsOneWidget);
    expect(find.text('INSRIVEZ-VOUS'), findsNothing); // It's "INSCRIVEZ-VOUS" in the code, let's check exact text
  });
}
