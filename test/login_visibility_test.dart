import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm password visibility toggle test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: LoginForm())));

    final passwordFieldFinder = find.byType(EditableText).last;

    EditableText passwordField = tester.widget<EditableText>(passwordFieldFinder);
    expect(passwordField.obscureText, isTrue);

    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);

    await tester.tap(toggleButtonFinder);
    await tester.pump();

    passwordField = tester.widget<EditableText>(passwordFieldFinder);
    expect(passwordField.obscureText, isFalse);

    await tester.tap(toggleButtonFinder);
    await tester.pump();

    passwordField = tester.widget<EditableText>(passwordFieldFinder);
    expect(passwordField.obscureText, isTrue);
  });
}
