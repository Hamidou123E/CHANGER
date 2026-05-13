import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('Delete confirmation dialog shows up', (WidgetTester tester) async {
    final event = {
      'title': 'Test Event',
      'location': 'Test Location',
      'description': 'Test Description',
      'date': '2023-10-10',
      'reminderEnabled': 'true'
    };

    await tester.pumpWidget(MaterialApp(
      home: EventDetailScreen(event: event),
    ));

    // Find the 'Supprimer' button and tap it
    final deleteButton = find.text('Supprimer');
    expect(deleteButton, findsOneWidget);
    await tester.tap(deleteButton);
    await tester.pumpAndSettle(); // Wait for the dialog to appear

    // Verify the dialog is shown
    expect(find.text("Supprimer l'évènement"), findsOneWidget);
    expect(find.text("Voulez-vous vraiment supprimer cet évènement ?"), findsOneWidget);

    // Tap 'Annuler' to close the dialog
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();

    // Verify dialog is closed
    expect(find.text("Supprimer l'évènement"), findsNothing);
  });
}
