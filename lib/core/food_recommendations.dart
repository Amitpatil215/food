import 'package:food/config/home_sections.dart';
import 'package:food/data/models/food_item_model.dart';

/// Recent → quick-add staples → high protein → alphabetical.
List<FoodItemModel> buildRecommendedFoods({
  required List<FoodItemModel> all,
  required List<String> recentIds,
  required FoodItemModel? Function(String id) getById,
}) {
  final seen = <String>{};
  final out = <FoodItemModel>[];

  for (final id in recentIds) {
    final food = getById(id);
    if (food != null && seen.add(food.id)) out.add(food);
  }

  for (final section in homeSections) {
    for (final id in section.foodIds) {
      final food = getById(id);
      if (food != null && seen.add(food.id)) out.add(food);
    }
  }

  for (final food in all) {
    if (food.proteinPer100g >= 10 && seen.add(food.id)) out.add(food);
  }

  final rest = all.where((f) => seen.add(f.id)).toList()
    ..sort((a, b) => a.name.compareTo(b.name));
  out.addAll(rest);
  return out;
}

List<FoodItemModel> sortFoodsByRecency(
  List<FoodItemModel> foods,
  List<String> recentIds,
) {
  final rank = {
    for (var i = 0; i < recentIds.length; i++) recentIds[i]: i,
  };
  return List<FoodItemModel>.from(foods)
    ..sort((a, b) {
      final ra = rank[a.id] ?? 999;
      final rb = rank[b.id] ?? 999;
      if (ra != rb) return ra.compareTo(rb);
      return a.name.compareTo(b.name);
    });
}

List<FoodItemModel> sortFoodsByRelevance(
  List<FoodItemModel> foods,
  String query,
) {
  final q = query.toLowerCase();
  return List<FoodItemModel>.from(foods)
    ..sort((a, b) {
      final an = a.name.toLowerCase();
      final bn = b.name.toLowerCase();
      final aStarts = an.startsWith(q);
      final bStarts = bn.startsWith(q);
      if (aStarts != bStarts) return aStarts ? -1 : 1;
      return an.compareTo(bn);
    });
}
