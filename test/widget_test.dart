import 'package:flutter_test/flutter_test.dart';
import 'package:apps_jelajahnusa/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const JelajahNusaApp());
    expect(find.text('JelajahNusa'), findsOneWidget);
  });
}
