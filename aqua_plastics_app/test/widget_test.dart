import 'package:flutter_test/flutter_test.dart';
import 'package:aqua_plastics_app/main.dart';

void main() {
  testWidgets('App loads', (WidgetTester tester) async {
    await tester.pumpWidget(const AquaPlasticsApp());
    expect(find.text('AQUA PLASTICS'), findsOneWidget);
  });
}
