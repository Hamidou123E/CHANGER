import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('Password visibility toggle test', (WidgetTester tester) async {
    // Build the LoginForm widget
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoginForm(),
        ),
      ),
    );

    // Find the EditableText in the password field.
    // LoginForm has two TextFormFields, email and password.
    // Password is the second one.
    final passwordFieldFinder = find.byType(EditableText).last;
    expect(passwordFieldFinder, findsOneWidget);

    // Check that the text is initially obscured
    EditableText passwordWidget = tester.widget<EditableText>(passwordFieldFinder);
    expect(passwordWidget.obscureText, isTrue);

    // Find the toggle button by its tooltip
    final toggleButtonFinder = find.byTooltip('Afficher le mot de passe');
    expect(toggleButtonFinder, findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Check that the text is now NOT obscured
    passwordWidget = tester.widget<EditableText>(passwordFieldFinder);
    expect(passwordWidget.obscureText, isFalse);

    // Check that the tooltip has changed
    expect(find.byTooltip('Masquer le mot de passe'), findsOneWidget);

    // Tap the toggle button again
    await tester.tap(find.byTooltip('Masquer le mot de passe'));
    await tester.pump();

    // Check that the text is obscured again
    passwordWidget = tester.widget<EditableText>(passwordFieldFinder);
    expect(passwordWidget.obscureText, isTrue);
  });
}
