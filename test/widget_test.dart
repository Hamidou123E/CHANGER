import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/login_screen.dart';

void main() {
  testWidgets('Login screen has Email and Mot de passe labels',
      (WidgetTester tester) async {
    // Build the LoginScreen.
    await tester.pumpWidget(const MaterialApp(
      home: LoginScreen(),
    ));

    // Verify that our labels exist.
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Mot de passe'), findsOneWidget);

    // Verify visibility toggle exists (starts as off)
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);
  });
}
