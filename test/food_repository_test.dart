import 'package:flutter_test/flutter_test.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/repositories/food_repository.dart';

import 'helpers/test_data.dart';

void main() {
  late AppDatabase db;
  late FoodRepository repo;

  setUp(() {
    db = AppDatabase.memory();
    repo = FoodRepository(db);
  });

  tearDown(() => db.close());

  test('insertCustom, getById, updateCustom, deleteCustom', () async {
    final item = testFood();
    await repo.insertCustom(item);

    final loaded = await repo.getById(item.id);
    expect(loaded?.name, 'Test Food');

    await repo.updateCustom(item.copyWith(name: 'Updated'));
    expect((await repo.getById(item.id))?.name, 'Updated');

    await repo.deleteCustom(item.id);
    expect(await repo.getById(item.id), isNull);
  });

  test('cannot delete seed food', () async {
    final seed = testFood(id: 'seed', isCustom: false);
    await db.into(db.foodItems).insert(seed.toCompanion());

    expect(() => repo.deleteCustom('seed'), throwsStateError);
  });

  test('search filters by name', () async {
    await repo.insertCustom(testFood(id: 'a', name: 'Paneer curry'));
    await repo.insertCustom(testFood(id: 'b', name: 'Jeera rice'));

    final results = await repo.search('paneer');
    expect(results, hasLength(1));
    expect(results.first.name, 'Paneer curry');
  });
}
