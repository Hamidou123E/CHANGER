import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isDarkMode: false));
    expect(find.text('CONNEXION'), findsOneWidget);
    expect(find.text('INSCRIVEZ-VOUS'), findsOneWidget);
  });
}
