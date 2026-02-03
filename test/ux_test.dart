import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';
import 'package:projet_evenements/screens/Signup/components/signup_form.dart';

void main() {
  testWidgets('LoginForm has visibility toggle and labels', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: LoginForm())));

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Mot de passe'), findsOneWidget);

    // Check for visibility toggle icon
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);

    // Tap it
    await tester.tap(find.byIcon(Icons.visibility_off));
    await tester.pump();

    expect(find.byIcon(Icons.visibility), findsOneWidget);
  });

  testWidgets('SignUpForm has visibility toggles and labels', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: SignUpForm())));

    expect(find.text('Prénom'), findsOneWidget);
    expect(find.text('Nom'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Mot de passe'), findsOneWidget);
    expect(find.text('Confirmez le mot de passe'), findsOneWidget);

    // Check for visibility toggle icons (there should be two initially)
    expect(find.byIcon(Icons.visibility_off), findsNWidgets(2));
  });
}
