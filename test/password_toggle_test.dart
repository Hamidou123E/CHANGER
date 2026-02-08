import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';
import 'package:projet_evenements/screens/Signup/components/signup_form.dart';

void main() {
  testWidgets('Login password visibility toggle test',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoginForm(),
        ),
      ),
    );

    final passwordFieldFinder = find.byType(TextField).last;
    expect(tester.widget<TextField>(passwordFieldFinder).obscureText, isTrue);

    final toggleButtonFinder = find.byType(IconButton);
    await tester.tap(toggleButtonFinder);
    await tester.pump();
    expect(tester.widget<TextField>(passwordFieldFinder).obscureText, isFalse);

    await tester.tap(toggleButtonFinder);
    await tester.pump();
    expect(tester.widget<TextField>(passwordFieldFinder).obscureText, isTrue);
  });

  testWidgets('Signup password visibility toggles test',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SignUpForm(),
        ),
      ),
    );

    // Indices: 0: prenom, 1: nom, 2: email, 3: password, 4: confirm
    final textFields = find.byType(TextField);
    final passwordFieldFinder = textFields.at(3);
    final confirmFieldFinder = textFields.at(4);

    expect(tester.widget<TextField>(passwordFieldFinder).obscureText, isTrue);
    expect(tester.widget<TextField>(confirmFieldFinder).obscureText, isTrue);

    final toggles = find.byType(IconButton);
    expect(toggles, findsNWidgets(2));

    // Toggle first password
    await tester.tap(toggles.first);
    await tester.pump();
    expect(tester.widget<TextField>(passwordFieldFinder).obscureText, isFalse);
    expect(tester.widget<TextField>(confirmFieldFinder).obscureText, isTrue);

    // Toggle confirm password
    await tester.tap(toggles.last);
    await tester.pump();
    expect(tester.widget<TextField>(passwordFieldFinder).obscureText, isFalse);
    expect(tester.widget<TextField>(confirmFieldFinder).obscureText, isFalse);
  });
}
