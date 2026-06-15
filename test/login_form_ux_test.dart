import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';
void main() {
  testWidgets('LoginForm toggle test', (WidgetTester t) async {
    await t.pumpWidget(const MaterialApp(home: Scaffold(body: LoginForm())));
    final f = find.byType(EditableText).last;
    expect(t.widget<EditableText>(f).obscureText, isTrue);
    await t.tap(find.byType(IconButton));
    await t.pump();
    expect(t.widget<EditableText>(f).obscureText, isFalse);
  });
}
