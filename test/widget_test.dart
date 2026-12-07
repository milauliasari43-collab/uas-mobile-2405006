import 'package:flutter_test/flutter_test.dart';
import 'package:katalog_kuliner/main.dart';

void main() {
  testWidgets('App loads login screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const KatalogKulinerApp());
    expect(find.text('Kopi & Rasa'), findsOneWidget);
  });
}