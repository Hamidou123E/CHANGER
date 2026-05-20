import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('Password visibility toggle test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: LoginForm())));
    final passwordFieldFinder = find.byType(EditableText).last;
    expect(tester.widget<EditableText>(passwordFieldFinder).obscureText, true);
    final toggleButtonFinder = find.byType(IconButton);
    expect(toggleButtonFinder, findsOneWidget);
    await tester.tap(toggleButtonFinder);
    await tester.pump();
    expect(tester.widget<EditableText>(passwordFieldFinder).obscureText, false);
    await tester.tap(toggleButtonFinder);
    await tester.pump();
    expect(tester.widget<EditableText>(passwordFieldFinder).obscureText, true);
  });
}
