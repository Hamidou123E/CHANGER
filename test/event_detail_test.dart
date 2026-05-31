import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('Delete confirmation test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: EventDetailScreen(event: {
      'title': 'E', 'location': 'L', 'description': 'D', 'date': '2023-10-27', 'reminderEnabled': 'false'
    })));
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text("Supprimer l'événement"), findsOneWidget);
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}
