import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/screens/Login/components/login_form.dart';

void main() {
  testWidgets('LoginForm toggle test', (WidgetTester t) async {
    await t.pumpWidget(const MaterialApp(home: Scaffold(body: LoginForm())));
    Finder f = find.byType(EditableText).last;
    expect((t.widget(f) as EditableText).obscureText, isTrue);
    await t.tap(find.byTooltip('Afficher'));
    await t.pump();
    expect((t.widget(f) as EditableText).obscureText, isFalse);
    await t.tap(find.byTooltip('Masquer'));
    await t.pump();
    expect((t.widget(f) as EditableText).obscureText, isTrue);
  });
}
