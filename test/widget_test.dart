import 'package:flutter_test/flutter_test.dart';
import 'package:projet_evenements/main.dart';

void main() {
  testWidgets('Welcome screen has login and signup buttons', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(
      isDarkMode: false,
    ));

    // Verify that "CONNEXION" button exists
    expect(find.text('CONNEXION'), findsOneWidget);
    // Verify that "INSCRIVEZ-VOUS" button exists
    expect(find.text('INSCRIVEZ-VOUS'), findsOneWidget);
  });
}
