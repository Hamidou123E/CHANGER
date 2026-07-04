
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('Password visibility toggle test', (WidgetTester tester) async {
    // Build the LoginForm
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoginForm(),
        ),
      ),
    );

    // Verify that the password is initially obscured
    // The password field is the second EditableText in the LoginForm
    final passwordFieldFinder = find.byType(EditableText).last;
    expect(passwordFieldFinder, findsOneWidget);
    EditableText passwordField = tester.widget(passwordFieldFinder);
    expect(passwordField.obscureText, isTrue);

    // Find the toggle button
    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Verify that the password is now visible
    passwordField = tester.widget(passwordFieldFinder);
    expect(passwordField.obscureText, isFalse);

    // Tap the toggle button again
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Verify that the password is obscured again
    passwordField = tester.widget(passwordFieldFinder);
    expect(passwordField.obscureText, isTrue);
  });
}
