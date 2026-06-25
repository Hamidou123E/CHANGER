import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Password visibility toggle test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isDarkMode: false));
    await tester.pumpAndSettle();

    // Navigate to Login Screen
    await tester.tap(find.text('CONNEXION'));
    await tester.pumpAndSettle();

    // Find the password field using EditableText
    final passwordFieldFinder = find.byType(EditableText).last;
    expect(passwordFieldFinder, findsOneWidget);

    EditableText passwordWidget = tester.widget(passwordFieldFinder);
    expect(passwordWidget.obscureText, isTrue);

    // Find and tap the visibility toggle button
    final toggleButtonFinder = find.byTooltip('Afficher le mot de passe');
    expect(toggleButtonFinder, findsOneWidget);

    await tester.tap(toggleButtonFinder);
    await tester.pumpAndSettle();

    // Verify it is now visible
    passwordWidget = tester.widget(passwordFieldFinder);
    expect(passwordWidget.obscureText, isFalse);
    expect(find.byTooltip('Masquer le mot de passe'), findsOneWidget);
  });
}
