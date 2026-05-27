import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('EventDetailScreen shows confirmation dialog when delete is pressed', (WidgetTester tester) async {
    final event = {
      'title': 'Test Event',
      'location': 'Test Location',
      'description': 'Test Description',
      'date': '2023-10-27',
      'reminderEnabled': 'false',
    };

    await tester.pumpWidget(MaterialApp(
      home: EventDetailScreen(event: event),
    ));

    // Find the 'Supprimer' button and tap it
    final deleteButton = find.text('Supprimer');
    expect(deleteButton, findsOneWidget);
    await tester.tap(deleteButton);
    await tester.pump(); // Trigger the dialog animation

    // Verify the dialog appears
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text("Supprimer l'événement"), findsOneWidget);
    expect(find.text("Voulez-vous vraiment supprimer cet événement ?"), findsOneWidget);

    // Verify 'Annuler' button exists
    expect(find.text('Annuler'), findsOneWidget);

    // Tap 'Annuler' and verify dialog is closed
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}
