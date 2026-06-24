import 'package:flutter_test/flutter_test.dart';
import 'package:food/app.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/database/app_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => AppServices.resetForTest());

  testWidgets('Food app seeds catalog and shows Search grid', (
    WidgetTester tester,
  ) async {
    await AppServices.open(database: AppDatabase.memory());

    await tester.pumpWidget(const FoodApp());
    await tester.pumpAndSettle();

    expect(find.text('Food'), findsOneWidget);

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(find.text('15 foods in catalog'), findsOneWidget);
    expect(find.text('Paneer butter masala'), findsOneWidget);
  });
}
