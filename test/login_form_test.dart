import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm password visibility toggle test', (WidgetTester tester) async {
    // Build LoginForm
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: LoginForm(),
      ),
    ));

    // Initially, password should be obscured
    // We check the TextField inside the TextFormField
    final textFieldFinder = find.descendant(
      of: find.byType(TextFormField).last,
      matching: find.byType(TextField),
    );
    TextField textField = tester.widget(textFieldFinder);
    expect(textField.obscureText, isTrue);

    // Find the toggle icon button
    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);

    // Tap the toggle button
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Now, password should NOT be obscured
    textField = tester.widget(textFieldFinder);
    expect(textField.obscureText, isFalse);

    // Find the icon and check if it changed to visibility
    final iconFinder = find.byIcon(Icons.visibility);
    expect(iconFinder, findsOneWidget);
  });
}
