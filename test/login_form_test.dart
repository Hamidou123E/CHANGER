import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('Password visibility toggle test', (WidgetTester tester) async {
    // Build the LoginForm within a MaterialApp to provide necessary context
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: LoginForm(),
      ),
    ));

    // Find the password field - it's the second TextFormField in LoginForm
    final passwordFieldFinder = find.byType(TextFormField).last;

    // Find the underlying TextField to check obscureText
    final textFieldFinder = find.descendant(of: passwordFieldFinder, matching: find.byType(TextField));

    // Check if the text is initially obscured
    TextField textField = tester.widget<TextField>(textFieldFinder);
    expect(textField.obscureText, isTrue);

    // Find the visibility toggle button
    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Check if the text is now visible
    textField = tester.widget<TextField>(textFieldFinder);
    expect(textField.obscureText, isFalse);

    // Tap again to hide
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Check if the text is obscured again
    textField = tester.widget<TextField>(textFieldFinder);
    expect(textField.obscureText, isTrue);
  });
}
