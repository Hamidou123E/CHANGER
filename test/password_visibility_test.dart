import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';
import 'package:projet_evenements/screens/Signup/components/signup_form.dart';

void main() {
  testWidgets('Login form password visibility toggle test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: LoginForm()),
    ));

    // Find the password field by looking for the underlying TextField
    final passwordTextFieldFinder = find.byType(TextField).at(1);
    TextField passwordTextField = tester.widget<TextField>(passwordTextFieldFinder);
    expect(passwordTextField.obscureText, isTrue);

    // Find the toggle button by tooltip
    final toggleButton = find.byTooltip('Afficher le mot de passe');
    expect(toggleButton, findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButton);
    await tester.pump();

    // Verify password is now visible
    passwordTextField = tester.widget<TextField>(passwordTextFieldFinder);
    expect(passwordTextField.obscureText, isFalse);

    // Tooltip should also be updated
    expect(find.byTooltip('Masquer le mot de passe'), findsOneWidget);
  });

  testWidgets('Signup form password visibility toggle test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: SignUpForm()),
    ));

    // Signup form has fields: Prénom, Nom, Email, Password, Confirm Password
    // underlying TextFields are at indices 0 to 4
    final passwordTextFieldFinder = find.byType(TextField).at(3);
    final confirmPasswordTextFieldFinder = find.byType(TextField).at(4);

    expect(tester.widget<TextField>(passwordTextFieldFinder).obscureText, isTrue);
    expect(tester.widget<TextField>(confirmPasswordTextFieldFinder).obscureText, isTrue);

    // Toggle password
    await tester.tap(find.byTooltip('Afficher le mot de passe').first);
    await tester.pump();

    expect(tester.widget<TextField>(passwordTextFieldFinder).obscureText, isFalse);
    expect(tester.widget<TextField>(confirmPasswordTextFieldFinder).obscureText, isTrue);

    // Toggle confirm password
    await tester.tap(find.byTooltip('Afficher le mot de passe'));
    await tester.pump();

    expect(tester.widget<TextField>(confirmPasswordTextFieldFinder).obscureText, isFalse);
  });
}
