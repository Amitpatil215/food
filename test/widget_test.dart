import 'package:flutter_test/flutter_test.dart';
import 'package:food/app.dart';

void main() {
  testWidgets('Food app loads with Home tab', (WidgetTester tester) async {
    await tester.pumpWidget(const FoodApp());
    await tester.pumpAndSettle();

    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Plan'), findsOneWidget);
  });
}
