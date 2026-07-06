import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('Password visibility toggle test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: LoginForm()),
    ));
    final editableTextFinder = find.byType(EditableText).last;
    EditableText editableText = tester.widget(editableTextFinder);
    expect(editableText.obscureText, isTrue);
    final toggleButton = find.byType(IconButton);
    expect(toggleButton, findsOneWidget);
    await tester.tap(toggleButton);
    await tester.pump();
    editableText = tester.widget(editableTextFinder);
    expect(editableText.obscureText, isFalse);
    await tester.tap(toggleButton);
    await tester.pump();
    editableText = tester.widget(editableTextFinder);
    expect(editableText.obscureText, isTrue);
  });
}
