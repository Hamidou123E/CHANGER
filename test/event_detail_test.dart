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

    // Find the Delete button
    final deleteButton = find.text('Supprimer');
    expect(deleteButton, findsOneWidget);

    // Tap it
    await tester.tap(deleteButton);
    await tester.pumpAndSettle();

    // Verify dialog appears
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Supprimer l\'événement'), findsOneWidget);
    expect(find.text('Voulez-vous vraiment supprimer cet événement ?'), findsOneWidget);

    // Tap Annuler
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();

    // Verify dialog is gone
    expect(find.byType(AlertDialog), findsNothing);
  });
}
