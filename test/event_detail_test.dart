import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  final Map<String, String> testEvent = {
    'title': 'Test Event',
    'location': 'Test Location',
    'description': 'Test Description',
    'date': '2023-10-27',
    'reminderEnabled': 'true',
  };

  testWidgets('EventDetailScreen shows confirmation dialog when clicking Supprimer', (WidgetTester tester) async {
    // We need to wrap EventDetailScreen in a MaterialApp with a route to test pops properly
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => EventDetailScreen(event: testEvent)),
          ),
          child: const Text('Go to Detail'),
        ),
      ),
    ));

    // Navigate to EventDetailScreen
    await tester.tap(find.text('Go to Detail'));
    await tester.pumpAndSettle();

    expect(find.byType(EventDetailScreen), findsOneWidget);

    // Find and tap the Supprimer button
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();

    // Verify dialog is shown
    expect(find.text('Confirmer la suppression'), findsOneWidget);
    expect(find.text('Voulez-vous vraiment supprimer cet événement ?'), findsOneWidget);

    // Tap Annuler in dialog
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();

    // Dialog should be gone, but still on Detail screen
    expect(find.text('Confirmer la suppression'), findsNothing);
    expect(find.byType(EventDetailScreen), findsOneWidget);

    // Tap Supprimer again to show dialog
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();

    // Tap Supprimer in dialog (the one with red text)
    // There are two 'Supprimer' texts now, one on the button behind and one in the dialog.
    // In AlertDialog, it's usually the last action.
    final deleteInDialog = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text('Supprimer'),
    );
    await tester.tap(deleteInDialog);
    await tester.pumpAndSettle();

    // Should have popped both dialog and screen, returning to 'Go to Detail' button
    expect(find.text('Confirmer la suppression'), findsNothing);
    expect(find.byType(EventDetailScreen), findsNothing);
    expect(find.text('Go to Detail'), findsOneWidget);
  });
}
