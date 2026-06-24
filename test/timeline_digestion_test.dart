import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/core/timeline_digestion.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';

ResolvedLog _log(DateTime at, {int satietyMin = 120, String name = 'Oats'}) {
  return (
    entry: LogEntryModel(
      id: 'e-${at.millisecondsSinceEpoch}',
      foodItemId: 'f1',
      date: '2025-06-24',
      mealType: 'breakfast',
      portionGrams: 100,
      loggedAt: at,
      sortOrder: 0,
    ),
    food: FoodItemModel(
      id: 'f1',
      name: name,
      imagePath: 'x.jpg',
      imageSource: 'asset',
      isCustom: false,
      tags: const [],
      kcalPer100g: 100,
      proteinPer100g: 10,
      fatPer100g: 5,
      carbsPer100g: 15,
      sugarG: 2,
      sodiumMg: 0,
      calciumMg: 0,
      ironMg: 0,
      fibreG: 4,
      vitamins: const {},
      defaultPortionG: 100,
      satietyScore: 0.7,
      satietyMinutes: satietyMin,
      glycemicProfile: 'medium',
      createdAt: DateTime(2024),
    ),
  );
}

void main() {
  test('beforeFirstLogInsight uses prior meal gap', () {
    final prior = _log(DateTime(2025, 6, 23, 21), name: 'Biryani');
    final first = _log(DateTime(2025, 6, 24, 9));
    final copy = beforeFirstLogInsight(
      now: DateTime(2025, 6, 24, 7, 30),
      firstEntry: first,
      priorEntry: prior,
    );
    expect(copy, isNotNull);
    expect(copy!.message, contains('Biryani'));
    expect(copy.message, contains('fast'));
    expect(copy.message, isNot(contains('Hunger')));
  });

  test('gapAfterEntry skipped for tiny gaps', () {
    final a = _log(DateTime(2025, 6, 24, 9));
    final b = _log(DateTime(2025, 6, 24, 9, 10));
    expect(
      gapAfterEntry(
        after: a,
        beforeNext: b,
        isToday: false,
        now: DateTime(2025, 6, 24, 12),
        day: DateTime(2025, 6, 24),
      ),
      isNull,
    );
  });

  test('gapAfterEntry shows fullness not hunger', () {
    final a = _log(DateTime(2025, 6, 24, 9), satietyMin: 180);
    final copy = gapAfterEntry(
      after: a,
      beforeNext: null,
      isToday: true,
      now: DateTime(2025, 6, 24, 10),
      day: DateTime(2025, 6, 24),
    );
    expect(copy, isNotNull);
    expect(copy!.subline, contains('Full until'));
    expect(copy.message, isNot(contains('Hunger')));
  });

  test('gapAfterEntry last meal hours since', () {
    final a = _log(DateTime(2025, 6, 24, 9), satietyMin: 60);
    final copy = gapAfterEntry(
      after: a,
      beforeNext: null,
      isToday: true,
      now: DateTime(2025, 6, 24, 13),
      day: DateTime(2025, 6, 24),
    );
    expect(copy, isNotNull);
    expect(copy!.message, contains('stomach mostly empty'));
  });
}
