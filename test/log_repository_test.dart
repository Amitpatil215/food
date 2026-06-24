import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/data/constants/meal_type.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/repositories/food_repository.dart';
import 'package:food/data/repositories/log_repository.dart';

import 'helpers/test_data.dart';

void main() {
  late AppDatabase db;
  late FoodRepository foodRepo;
  late LogRepository logRepo;

  setUp(() async {
    db = AppDatabase.memory();
    foodRepo = FoodRepository(db);
    logRepo = LogRepository(db, foodRepo);
    await foodRepo.insertCustom(testFood(id: 'food-1'));
  });

  tearDown(() => db.close());

  test('add, updatePortion, dailyMacros, delete', () async {
    final date = formatLogDate(DateTime(2025, 6, 24));
    final entry = await logRepo.add(
      foodItemId: 'food-1',
      date: date,
      mealType: MealType.breakfast,
      portionGrams: 100,
    );

    expect(entry.portionGrams, 100);

    await logRepo.updatePortion(entry.id, 200);
    final rows = await logRepo.getByDate(date);
    expect(rows.single.portionGrams, 200);

    final macros = await logRepo.dailyMacrosForDate(date);
    expect(macros.kcal, 200);
    expect(macros.protein, 20);

    await logRepo.delete(entry.id);
    expect(await logRepo.getByDate(date), isEmpty);
  });

  test('reorder updates sortOrder', () async {
    final date = formatLogDate(DateTime(2025, 6, 24));
    final a = await logRepo.add(
      foodItemId: 'food-1',
      date: date,
      mealType: MealType.lunch,
      portionGrams: 100,
    );
    final b = await logRepo.add(
      foodItemId: 'food-1',
      date: date,
      mealType: MealType.lunch,
      portionGrams: 100,
    );

    await logRepo.reorder(date, MealType.lunch, [b.id, a.id]);
    final rows = await logRepo.getByDate(date);
    expect(rows.map((e) => e.id).toList(), [b.id, a.id]);
  });

  test('getRecentFoodIds returns latest unique foods', () async {
    await foodRepo.insertCustom(testFood(id: 'food-2', name: 'Other'));
    final d1 = formatLogDate(DateTime(2025, 6, 20));
    final d2 = formatLogDate(DateTime(2025, 6, 21));

    await logRepo.add(
      foodItemId: 'food-1',
      date: d1,
      mealType: MealType.snacks,
      portionGrams: 50,
      loggedAt: DateTime(2025, 6, 20, 8),
    );
    await logRepo.add(
      foodItemId: 'food-2',
      date: d2,
      mealType: MealType.snacks,
      portionGrams: 50,
      loggedAt: DateTime(2025, 6, 21, 9),
    );

    final recent = await logRepo.getRecentFoodIds();
    expect(recent.first, 'food-2');
    expect(recent, contains('food-1'));
  });
}
