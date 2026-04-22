import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('Delete confirmation dialog test', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: EventDetailScreen(event: {
        'title': 'Test', 'location': 'L', 'description': 'D', 'date': '2023-01-01'
      }),
    ));
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text("Supprimer l'évènement"), findsOneWidget);
  });
}
