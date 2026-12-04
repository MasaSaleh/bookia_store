import 'package:flutter_test/flutter_test.dart';

import 'package:bookia_store/main.dart';

void main() {
  testWidgets('App starts on splash', (WidgetTester tester) async {
    await tester.pumpWidget(const BookiaApp());
    expect(find.text('Order Your Book Now!'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
