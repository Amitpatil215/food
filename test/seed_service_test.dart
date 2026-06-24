import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/services/seed_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;

  setUp(() {
    db = AppDatabase.memory();
  });

  tearDown(() => db.close());

  test('seedIfNeeded inserts 300+ foods on first run', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => '.',
    );

    final service = SeedService(db);
    final result = await service.seedIfNeeded();

    expect(result.skipped, isFalse);
    expect(result.version, 2);
    expect(result.inserted, greaterThanOrEqualTo(300));

    final foods = await db.select(db.foodItems).get();
    expect(foods.length, greaterThanOrEqualTo(300));
    expect(
      foods.any((f) => f.id == 'vitamin-b12-tablet'),
      isTrue,
    );
    expect(foods.any((f) => f.id == 'biotin-tablet'), isTrue);

    final again = await service.seedIfNeeded();
    expect(again.skipped, isTrue);
    expect(again.inserted, 0);
  });
}
