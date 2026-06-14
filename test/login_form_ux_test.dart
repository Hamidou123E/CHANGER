import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';
import 'package:projet_evenements/constants.dart';

void main() {
  testWidgets('Password visibility toggle works', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoginForm(),
        ),
      ),
    );

    // Initial state: password should be obscured
    final passwordField = find.byType(EditableText).last;
    expect((tester.widget(passwordField) as EditableText).obscureText, isTrue);

    // Find the toggle button by icon
    final toggleButton = find.byType(IconButton);
    expect(toggleButton, findsOneWidget);
    expect(find.byIcon(Icons.visibility), findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButton);
    await tester.pump();

    // Verify password is no longer obscured
    expect((tester.widget(passwordField) as EditableText).obscureText, isFalse);
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);

    // Tap again to obscure
    await tester.tap(toggleButton);
    await tester.pump();
    expect((tester.widget(passwordField) as EditableText).obscureText, isTrue);
  });
}
