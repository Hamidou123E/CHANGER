import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm password visibility toggle test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: LoginForm(),
      ),
    ));

    // Find the password field
    final passwordFieldFinder = find.byType(TextFormField).at(1);
    expect(passwordFieldFinder, findsOneWidget);

    // Verify it is obscured by default
    // In Flutter widget tests, for TextFormField, we need to find the underlying TextField
    final textFieldFinder = find.descendant(of: passwordFieldFinder, matching: find.byType(TextField));
    TextField textField = tester.widget<TextField>(textFieldFinder);
    expect(textField.obscureText, isTrue);

    // Find the visibility toggle button
    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Verify it is no longer obscured
    textField = tester.widget<TextField>(textFieldFinder);
    expect(textField.obscureText, isFalse);

    // Tap it again
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Verify it is obscured again
    textField = tester.widget<TextField>(textFieldFinder);
    expect(textField.obscureText, isTrue);
  });
}
