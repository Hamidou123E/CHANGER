import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';
import 'package:projet_evenements/screens/Signup/components/signup_form.dart';

void main() {
  group('Password Visibility Toggle Tests', () {
    testWidgets('LoginForm password visibility toggle works',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: LoginForm()),
      ));

      // Find all TextFields
      final textFields = find.byType(TextField);
      expect(textFields, findsNWidgets(2));

      // The second one is the password field
      final passwordFieldFinder = textFields.at(1);

      // Verify initial state: obscureText should be true
      TextField passwordField = tester.widget(passwordFieldFinder);
      expect(passwordField.obscureText, isTrue);

      // Find the visibility toggle button by tooltip
      final toggleButtonFinder = find.byTooltip('Afficher le mot de passe');
      expect(toggleButtonFinder, findsOneWidget);

      // Tap the toggle button
      await tester.tap(toggleButtonFinder);
      await tester.pump();

      // Verify updated state: obscureText should be false
      passwordField = tester.widget(passwordFieldFinder);
      expect(passwordField.obscureText, isFalse);

      // Verify tooltip changed
      expect(find.byTooltip('Masquer le mot de passe'), findsOneWidget);

      // Tap again to hide
      await tester.tap(find.byTooltip('Masquer le mot de passe'));
      await tester.pump();

      // Verify back to obscure
      passwordField = tester.widget(passwordFieldFinder);
      expect(passwordField.obscureText, isTrue);
    });

    testWidgets('SignUpForm password visibility toggles work',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: SignUpForm()),
      ));

      // Find all TextFields
      final formFields = find.byType(TextField);
      // Prénom, Nom, Email, Password, Confirm Password = 5 fields
      expect(formFields, findsNWidgets(5));

      final passwordFieldFinder = formFields.at(3);
      final confirmPasswordFieldFinder = formFields.at(4);

      // Verify initial states
      expect((tester.widget(passwordFieldFinder) as TextField).obscureText,
          isTrue);
      expect(
          (tester.widget(confirmPasswordFieldFinder) as TextField).obscureText,
          isTrue);

      // Find toggles
      final toggles = find.byTooltip('Afficher le mot de passe');
      expect(toggles, findsNWidgets(2));

      // Toggle first password
      await tester.tap(toggles.first);
      await tester.pump();

      expect((tester.widget(passwordFieldFinder) as TextField).obscureText,
          isFalse);
      expect(
          (tester.widget(confirmPasswordFieldFinder) as TextField).obscureText,
          isTrue);

      // Toggle confirm password
      await tester.tap(toggles.last);
      await tester.pump();

      expect((tester.widget(passwordFieldFinder) as TextField).obscureText,
          isFalse);
      expect(
          (tester.widget(confirmPasswordFieldFinder) as TextField).obscureText,
          isFalse);
    });
  });
}
