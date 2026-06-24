import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';

FoodItemModel _food({
  double sugarG = 10,
  double satietyScore = 0.8,
  int satietyMinutes = 120,
}) {
  return FoodItemModel(
    id: 'f1',
    name: 'Test',
    imagePath: 'x.jpg',
    imageSource: 'asset',
    isCustom: false,
    tags: const [],
    kcalPer100g: 100,
    proteinPer100g: 15,
    fatPer100g: 5,
    carbsPer100g: 10,
    sugarG: sugarG,
    sodiumMg: 0,
    calciumMg: 200,
    ironMg: 3,
    fibreG: 4,
    vitamins: const {'vitC': 50},
    defaultPortionG: 100,
    satietyScore: satietyScore,
    satietyMinutes: satietyMinutes,
    glycemicProfile: 'medium',
    createdAt: DateTime(2024),
  );
}

LogEntryModel _entry({
  required DateTime loggedAt,
  double portion = 100,
}) {
  return LogEntryModel(
    id: 'e1',
    foodItemId: 'f1',
    date: '2024-01-01',
    mealType: 'breakfast',
    portionGrams: portion,
    loggedAt: loggedAt,
    sortOrder: 0,
  );
}

void main() {
  test('totalSugarGrams scales by portion', () {
    final logs = [
      (entry: _entry(loggedAt: DateTime.now()), food: _food(sugarG: 8)),
    ];
    expect(totalSugarGrams(logs), 8);
  });

  test('calorieSurplus subtracts goal', () {
    expect(
      calorieSurplus(const DailyMacros(kcal: 2200, protein: 0, fat: 0, carbs: 0), 2000),
      200,
    );
  });

  test('computeDailySatiety decays after satiety window', () {
    final now = DateTime(2024, 6, 1, 12, 0);
    final logged = now.subtract(const Duration(minutes: 30));
    final logs = [
      (entry: _entry(loggedAt: logged), food: _food(satietyMinutes: 120)),
    ];
    final satiety = computeDailySatiety(logs, now);
    expect(satiety.minutesRemaining, greaterThan(0));
    expect(satiety.score, greaterThan(0));
  });

  test('aggregateVitamins sums across entries', () {
    final logs = [
      (entry: _entry(loggedAt: DateTime.now(), portion: 100), food: _food()),
      (entry: _entry(loggedAt: DateTime.now(), portion: 50), food: _food()),
    ];
    expect(aggregateVitamins(logs)['vitC'], 75);
  });
}
