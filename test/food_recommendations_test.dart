import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/food_recommendations.dart';
import 'package:food/data/models/food_item_model.dart';

FoodItemModel _food(String id, {double protein = 5}) => FoodItemModel(
      id: id,
      name: id,
      imagePath: 'x.jpg',
      imageSource: 'asset',
      isCustom: false,
      tags: const [],
      kcalPer100g: 100,
      proteinPer100g: protein,
      fatPer100g: 5,
      carbsPer100g: 10,
      sugarG: 0,
      sodiumMg: 0,
      calciumMg: 0,
      ironMg: 0,
      fibreG: 0,
      vitamins: const {},
      defaultPortionG: 100,
      satietyScore: 0.5,
      satietyMinutes: 60,
      glycemicProfile: 'medium',
      createdAt: DateTime(2024),
    );

void main() {
  test('buildRecommendedFoods puts recent and quick-add first', () {
    final all = [
      _food('zebra'),
      _food('alpha'),
      _food('paneer-butter-masala', protein: 12),
    ];
    final ids = {'paneer-butter-masala', 'zebra', 'alpha'};

    final out = buildRecommendedFoods(
      all: all,
      recentIds: ['zebra'],
      getById: (id) => ids.contains(id) ? all.firstWhere((f) => f.id == id) : null,
    );

    expect(out.first.id, 'zebra');
    expect(out.map((f) => f.id), contains('paneer-butter-masala'));
  });

  test('sortFoodsByRelevance prefers name prefix matches', () {
    final foods = [_food('dal'), _food('paneer'), _food('palak paneer')];
    final sorted = sortFoodsByRelevance(foods, 'pane');
    expect(sorted.first.id, 'paneer');
  });
}
