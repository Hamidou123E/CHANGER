import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('App starts at Welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isDarkMode: false));
    expect(find.text("Bienvenue sur votre plateforme d'évènements"), findsOneWidget);
  });
}
