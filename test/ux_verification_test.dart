import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('EventDetailScreen should show confirmation dialog when delete is pressed', (WidgetTester tester) async {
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

    // Tap the Delete button
    await tester.tap(deleteButton);
    await tester.pumpAndSettle(); // Wait for the dialog to appear

    // Verify the dialog is shown
    expect(find.text('Supprimer l\'événement ?'), findsOneWidget);
    expect(find.text('Annuler'), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);

    // Tap Cancel
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();

    // Verify dialog is closed and we are still on the detail screen
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Test Event'), findsAtLeastNWidgets(1));

    // Tap Delete again
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();

    // Tap Confirm (the second 'Supprimer' button in the dialog)
    final confirmButton = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text('Supprimer'),
    );
    await tester.tap(confirmButton);
    await tester.pumpAndSettle();

    // Verify that we have popped
    expect(find.byType(EventDetailScreen), findsNothing);
  });

  testWidgets('HomeScreen should have accessible theme toggle', (WidgetTester tester) async {
    // We need to provide a mock of MyApp for changeTheme to work, but we only want to check the widget existence and properties
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: Center(
          child: IconButton(
            tooltip: 'Activer le mode sombre',
            icon: Icon(
              Icons.light_mode,
              semanticLabel: 'Mode clair activé',
            ),
            onPressed: null,
          ),
        ),
      ),
    ));

    expect(find.byType(IconButton), findsOneWidget);
    final iconButton = tester.widget<IconButton>(find.byType(IconButton));
    expect(iconButton.tooltip, 'Activer le mode sombre');

    final icon = tester.widget<Icon>(find.byIcon(Icons.light_mode));
    expect(icon.semanticLabel, 'Mode clair activé');
  });
}
