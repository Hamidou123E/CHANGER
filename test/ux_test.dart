import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm password visibility toggle test', (WidgetTester tester) async {
    // Build the LoginForm widget
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoginForm(),
        ),
      ),
    );

    // Find all text fields
    final textFieldFinder = find.byType(TextField);
    expect(textFieldFinder, findsNWidgets(2)); // Email and Password

    // The second one should be the password field
    final passwordFieldFinder = textFieldFinder.at(1);

    // Check if it is initially obscured
    TextField passwordField = tester.widget<TextField>(passwordFieldFinder);
    expect(passwordField.obscureText, isTrue);

    // Find the visibility toggle button
    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Check if it is now NOT obscured
    final updatedPasswordField = tester.widget<TextField>(find.byType(TextField).at(1));
    expect(updatedPasswordField.obscureText, isFalse);

    // Tap the toggle button again
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Check if it is obscured again
    final finalPasswordField = tester.widget<TextField>(find.byType(TextField).at(1));
    expect(finalPasswordField.obscureText, isTrue);
  });
}
