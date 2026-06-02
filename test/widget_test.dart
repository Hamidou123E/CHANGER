import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';
import 'package:projet_evenements/screens/Login/login_screen.dart';

void main() {
  testWidgets('Welcome screen has expected title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that our welcome title is present
    expect(find.text("Bienvenue sur votre plateforme d'évènements"), findsOneWidget);
  });
}
