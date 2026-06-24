import 'package:food/data/models/food_item_model.dart';

/// Curated swaps aligned with in-app nutrition education.
const curatedAlternatives = <String, List<String>>{
  'paratha': ['chapati'],
  'samosa': ['idli', 'salad'],
  'biryani': ['dal-tadka', 'chicken-curry'],
  'jeera-rice': ['dal-tadka', 'idli'],
  'dosa': ['idli'],
  'paneer-butter-masala': ['dal-tadka', 'chicken-curry'],
  'banana': ['yogurt'],
};

int _glycemicRank(String profile) => switch (profile) {
      'low' => 2,
      'medium' => 1,
      _ => 0,
    };

double foodHealthScore(FoodItemModel food) {
  final gi = _glycemicRank(food.glycemicProfile).toDouble();
  final kcalPenalty =
      food.kcalPer100g > 220 ? (food.kcalPer100g - 220) / 40 : 0.0;

  return food.proteinPer100g * 2 +
      food.fibreG * 3 +
      food.satietyScore * 20 +
      gi * 8 -
      food.sugarG * 2 -
      kcalPenalty -
      food.sodiumMg / 250;
}

/// True when [candidate] is a meaningfully healthier pick than [current].
bool isBetterAlternative(FoodItemModel candidate, FoodItemModel current) {
  if (candidate.id == current.id) return false;
  if (foodHealthScore(candidate) < foodHealthScore(current) + 2) return false;

  var wins = 0;
  if (candidate.sugarG < current.sugarG - 0.5) wins++;
  if (candidate.kcalPer100g < current.kcalPer100g - 15) wins++;
  if (candidate.proteinPer100g > current.proteinPer100g + 1) wins++;
  if (candidate.fibreG > current.fibreG + 0.5) wins++;
  if (candidate.satietyScore > current.satietyScore + 0.05) wins++;
  if (_glycemicRank(candidate.glycemicProfile) >
      _glycemicRank(current.glycemicProfile)) {
    wins++;
  }
  if (candidate.sodiumMg < current.sodiumMg - 40) wins++;

  return wins >= 2;
}

bool _sharesMealContext(FoodItemModel a, FoodItemModel b) {
  if (a.tags.any(b.tags.contains)) return true;
  return curatedAlternatives[a.id]?.contains(b.id) ?? false;
}

bool shouldSuggestAlternatives(FoodItemModel food, List<FoodItemModel> all) {
  if (curatedAlternatives.containsKey(food.id)) return true;
  if (all.length < 2) return false;

  final scores = all.map(foodHealthScore).toList()..sort();
  final median = scores[scores.length ~/ 2];
  return foodHealthScore(food) < median;
}

/// Better swaps for [food] — curated first, then similar tagged foods.
List<FoodItemModel> buildBetterAlternatives({
  required FoodItemModel food,
  required List<FoodItemModel> all,
  required FoodItemModel? Function(String id) getById,
  int limit = 6,
}) {
  if (!shouldSuggestAlternatives(food, all)) return [];

  final seen = <String>{food.id};
  final out = <FoodItemModel>[];

  for (final id in curatedAlternatives[food.id] ?? const []) {
    final alt = getById(id);
    if (alt != null && seen.add(alt.id)) out.add(alt);
  }

  final scored = <({FoodItemModel food, double delta})>[];
  for (final candidate in all) {
    if (!seen.add(candidate.id)) continue;
    if (!_sharesMealContext(food, candidate)) continue;
    if (!isBetterAlternative(candidate, food)) continue;
    scored.add((
      food: candidate,
      delta: foodHealthScore(candidate) - foodHealthScore(food),
    ));
  }

  scored.sort((a, b) => b.delta.compareTo(a.delta));
  out.addAll(scored.map((e) => e.food));

  return out.take(limit).toList();
}
