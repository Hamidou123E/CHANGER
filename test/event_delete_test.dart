import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/event_detail_screen.dart';

void main() {
  testWidgets('EventDetailScreen shows confirmation dialog on delete', (WidgetTester tester) async {
    final event = {'title': 'T', 'location': 'L', 'description': 'D', 'date': '2023-10-10', 'reminderEnabled': 'false'};
    await tester.pumpWidget(MaterialApp(home: EventDetailScreen(event: event)));
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Supprimer'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(EventDetailScreen), findsNothing);
  });
}
