import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Welcome screen to Login screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isDarkMode: false));
    expect(find.text('CONNEXION'), findsOneWidget);
    await tester.tap(find.text('CONNEXION'));
    await tester.pumpAndSettle();
    expect(find.text('Votre email'), findsOneWidget);
  });
}
