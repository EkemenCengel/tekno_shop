import 'package:flutter_test/flutter_test.dart';
import 'package:tekno_shop/main.dart';

void main() {
  testWidgets('App renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const TeknoShopApp());
    expect(find.text('TeknoShop'), findsOneWidget);
  });
}
