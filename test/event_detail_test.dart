import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('Delete confirmation dialog test', (tester) async {
    await tester.pumpWidget(MaterialApp(home: EventDetailScreen(event: {
      'title': 'T', 'location': 'L', 'description': 'D', 'date': '2023-01-01', 'reminderEnabled': 'false'
    })));
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    expect(find.text("Supprimer l'évènement"), findsOneWidget);
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.text("Supprimer l'évènement"), findsNothing);
  });
}
