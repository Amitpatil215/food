import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food/app.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/database/app_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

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

    expect(find.text('15 results'), findsOneWidget);
    expect(find.text('High protein'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'paneer');
    await tester.pumpAndSettle();
    expect(find.text('Paneer butter masala'), findsOneWidget);
  });
}
