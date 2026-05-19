import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm password visibility toggle test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoginForm(),
        ),
      ),
    );

    // Find the password field by hint text
    final passwordFieldFinder = find.byType(EditableText).last;

    // Verify initial state: obscureText should be true
    EditableText passwordField = tester.widget(passwordFieldFinder);
    expect(passwordField.obscureText, isTrue);

    // Find and click the visibility toggle button
    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);

    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Verify toggled state: obscureText should be false
    passwordField = tester.widget(passwordFieldFinder);
    expect(passwordField.obscureText, isFalse);

    // Check tooltip
    final IconButton toggleButton = tester.widget(toggleButtonFinder);
    expect(toggleButton.tooltip, 'Masquer le mot de passe');
  });
}
