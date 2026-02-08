import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/home_screen.dart';

void main() {
  testWidgets('Theme toggle tooltip and semantics test',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );

    final iconButtonFinder = find.byType(IconButton);
    expect(iconButtonFinder, findsOneWidget);

    final IconButton iconButton = tester.widget<IconButton>(iconButtonFinder);
    expect(iconButton.tooltip, isNotNull);
    expect(iconButton.tooltip,
        anyOf("Passer au mode clair", "Passer au mode sombre"));

    final iconFinder = find.byType(Icon);
    final Icon icon = tester.widget<Icon>(iconFinder.first);
    expect(icon.semanticLabel, isNotNull);
    expect(
        icon.semanticLabel, anyOf("Mode sombre activé", "Mode clair activé"));
  });
}
