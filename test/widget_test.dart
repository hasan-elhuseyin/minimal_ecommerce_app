import 'package:flutter_test/flutter_test.dart';

import 'package:minimal_ecommerce_app/main.dart';

void main() {
  testWidgets('shows the welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MinimalECommerceApp());

    expect(find.text('Minimal E-Commerce App'), findsOneWidget);
    expect(find.text('Start Shopping'), findsOneWidget);
  });
}
