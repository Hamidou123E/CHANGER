import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('Delete confirmation dialog shows up',
      (WidgetTester tester) async {
    final event = {
      'title': 'Test Event',
      'location': 'Test Location',
      'description': 'Test Description',
      'date': '2023-10-27',
      'reminderEnabled': 'false'
    };

    await tester.pumpWidget(MaterialApp(
      home: EventDetailScreen(event: event),
    ));

    // Find the "Supprimer" button
    final deleteButton = find.text('Supprimer');
    expect(deleteButton, findsOneWidget);

    // Tap the button
    await tester.tap(deleteButton);
    await tester.pumpAndSettle();

    // Verify dialog is shown
    expect(find.text('Confirmer la suppression'), findsOneWidget);
    expect(find.text('Annuler'), findsOneWidget);

    // Tap Annuler
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();

    // Verify dialog is gone
    expect(find.text('Confirmer la suppression'), findsNothing);
  });
}
