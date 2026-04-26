import 'package:flutter_test/flutter_test.dart';

import 'package:foodorder/app/app.dart';

void main() {
  testWidgets('App builds without throwing', (WidgetTester tester) async {
    await tester.pumpWidget(const TiffinBiteApp());
  });
}
