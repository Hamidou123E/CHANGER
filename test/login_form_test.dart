import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/login_screen.dart';

void main() {
  testWidgets('LoginForm has password visibility toggle', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: LoginScreen(),
    ));

    // Find the password field.
    final passwordFieldFinder = find.widgetWithText(TextFormField, "Votre mot de passe");
    expect(passwordFieldFinder, findsOneWidget);

    // Find the toggle button by tooltip.
    final toggleButtonFinder = find.byTooltip("Afficher le mot de passe");
    expect(toggleButtonFinder, findsOneWidget);

    // Verify it is initially obscured.
    // We can find the EditableText inside the TextFormField and check its obscureText property.
    EditableText getEditableText() {
      return tester.widget<EditableText>(
        find.descendant(
          of: passwordFieldFinder,
          matching: find.byType(EditableText),
        ),
      );
    }

    expect(getEditableText().obscureText, isTrue);

    // Tap the toggle button
    await tester.tap(toggleButtonFinder);
    await tester.pump();

    // Verify it is no longer obscured
    expect(getEditableText().obscureText, isFalse);

    // Tooltip should have changed
    expect(find.byTooltip("Masquer le mot de passe"), findsOneWidget);
  });
}
