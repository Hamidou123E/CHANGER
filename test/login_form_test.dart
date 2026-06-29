import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm has email icon and password toggle', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: LoginForm(),
      ),
    ));

    // Verify email field uses Icons.email
    expect(find.byIcon(Icons.email), findsOneWidget);

    // Verify password field starts obscured
    final passwordField = find.byType(EditableText).last;
    expect(tester.widget<EditableText>(passwordField).obscureText, isTrue);

    // Verify visibility toggle exists
    expect(find.byIcon(Icons.visibility), findsOneWidget);

    // Tap toggle
    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();

    // Verify password field is now revealed
    expect(tester.widget<EditableText>(passwordField).obscureText, isFalse);
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);

    // Verify button text is "CONNEXION"
    expect(find.text('CONNEXION'), findsOneWidget);
  });
}
