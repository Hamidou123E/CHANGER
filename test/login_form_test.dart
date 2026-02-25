import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm has email and password fields with labels', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: LoginForm()),
    ));

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Mot de passe'), findsOneWidget);
    expect(find.text('exemple@mail.com'), findsOneWidget);
  });

  testWidgets('Password visibility toggle works', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: LoginForm()),
    ));

    // Find the TextField within the TextFormField with label 'Mot de passe'
    Finder findPasswordField() => find.descendant(
          of: find.ancestor(
            of: find.text('Mot de passe'),
            matching: find.byType(TextFormField),
          ),
          matching: find.byType(TextField),
        );

    TextField getTextField() => tester.widget<TextField>(findPasswordField());

    // Initially password should be obscured
    expect(getTextField().obscureText, isTrue);

    // Find toggle button by tooltip
    final toggleButton = find.byTooltip('Afficher/Masquer le mot de passe');
    expect(toggleButton, findsOneWidget);

    // Tap toggle button
    await tester.tap(toggleButton);
    await tester.pump();

    // Now password should not be obscured
    expect(getTextField().obscureText, isFalse);

    // Tap again to obscure
    await tester.tap(toggleButton);
    await tester.pump();
    expect(getTextField().obscureText, isTrue);
  });
}
