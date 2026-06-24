import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food/app.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/features/shell/main_shell.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const FoodApp());
  await tester.pump();
  for (var i = 0; i < 50; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    if (find.byType(MainShell).evaluate().isNotEmpty) return;
  }
  fail('MainShell did not load');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppServices.resetForTest();
    await AppServices.open(database: AppDatabase.memory());
  });

  tearDown(() async => AppServices.resetForTest());

  testWidgets('Home and Search flows work', (WidgetTester tester) async {
    await pumpApp(tester);

    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Search food...'), findsOneWidget);
    expect(find.text('Quick add'), findsOneWidget);
    expect(find.text('Calories'), findsOneWidget);

    final navContext = tester.element(find.byType(MainShell));
    Provider.of<NavigationProvider>(navContext, listen: false).goToSearch();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('15 results'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'paneer');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Paneer butter masala'), findsOneWidget);
  });
}
