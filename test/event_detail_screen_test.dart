import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('Delete confirmation dialog test', (tester) async {
    final event = {'title': 'T', 'date': '2023-01-01'};
    await tester.pumpWidget(MaterialApp(home: EventDetailScreen(event: event)));
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    expect(find.text('Confirmation'), findsOneWidget);

    // Test Cancel
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.text('Confirmation'), findsNothing);

    // Test Confirm Delete
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer').last); // The one in the dialog
    await tester.pumpAndSettle();
    expect(find.text('Confirmation'), findsNothing);
  });
}
