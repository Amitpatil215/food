import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/food_alternatives.dart';
import 'package:food/data/models/food_item_model.dart';

FoodItemModel _food(
  String id, {
  List<String> tags = const ['veg'],
  double kcal = 200,
  double protein = 8,
  double sugar = 2,
  double fibre = 2,
  double satiety = 0.6,
  String gi = 'medium',
  double sodium = 300,
}) =>
    FoodItemModel(
      id: id,
      name: id,
      imagePath: 'x.jpg',
      imageSource: 'asset',
      isCustom: false,
      tags: tags,
      kcalPer100g: kcal,
      proteinPer100g: protein,
      fatPer100g: 8,
      carbsPer100g: 30,
      sugarG: sugar,
      sodiumMg: sodium,
      calciumMg: 0,
      ironMg: 0,
      fibreG: fibre,
      vitamins: const {},
      defaultPortionG: 100,
      satietyScore: satiety,
      satietyMinutes: 90,
      glycemicProfile: gi,
      createdAt: DateTime(2024),
    );

void main() {
  test('buildBetterAlternatives returns curated swap for paratha', () {
    final paratha = _food('paratha', kcal: 290, protein: 7, gi: 'medium');
    final chapati = _food('chapati', kcal: 240, protein: 8, fibre: 4.2);
    final all = [paratha, chapati];

    final out = buildBetterAlternatives(
      food: paratha,
      all: all,
      getById: (id) => all.where((f) => f.id == id).firstOrNull,
    );

    expect(out.map((f) => f.id), contains('chapati'));
  });

  test('buildBetterAlternatives is empty for already healthy food', () {
    final salad = _food(
      'salad',
      tags: ['veg', 'low_carb'],
      kcal: 45,
      protein: 2,
      sugar: 3,
      fibre: 2.8,
      satiety: 0.45,
      gi: 'low',
      sodium: 90,
    );
    final yogurt = _food('yogurt', kcal: 72, protein: 5, gi: 'low');

    final out = buildBetterAlternatives(
      food: salad,
      all: [salad, yogurt],
      getById: (id) => [salad, yogurt].where((f) => f.id == id).firstOrNull,
    );

    expect(
      out,
      isEmpty,
      reason: 'scores salad=${foodHealthScore(salad)} yogurt=${foodHealthScore(yogurt)} '
          'ids=${out.map((f) => f.id).toList()}',
    );
  });

  test('isBetterAlternative requires multiple nutrition wins', () {
    final heavy = _food('samosa', kcal: 260, protein: 5, sugar: 1.5, gi: 'high');
    final light = _food('idli', kcal: 130, protein: 4, sugar: 0.3, gi: 'high');

    expect(isBetterAlternative(light, heavy), isFalse);

    final better = _food(
      'idli',
      kcal: 130,
      protein: 4,
      sugar: 0.3,
      fibre: 1.5,
      satiety: 0.5,
      gi: 'low',
      sodium: 180,
    );
    expect(isBetterAlternative(better, heavy), isTrue);
  });
}
