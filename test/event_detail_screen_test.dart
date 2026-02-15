import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('EventDetailScreen shows confirmation dialog when deleting',
      (WidgetTester tester) async {
    final event = {'title': 'T', 'location': 'L', 'description': 'D', 'date': '2023-10-27', 'reminderEnabled': 'false'};
    await tester.pumpWidget(MaterialApp(home: EventDetailScreen(event: event)));

    final deleteButton = find.text('Supprimer');
    await tester.tap(deleteButton);
    await tester.pumpAndSettle();

    expect(find.text('Confirmer la suppression'), findsOneWidget);

    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.text('Confirmer la suppression'), findsNothing);

    await tester.tap(deleteButton);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text('Supprimer')));
    await tester.pumpAndSettle();

    expect(find.byType(EventDetailScreen), findsNothing);
  });
}
