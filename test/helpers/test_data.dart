import 'package:food/data/models/food_item_model.dart';

FoodItemModel testFood({
  String id = 'test-food',
  String name = 'Test Food',
  bool isCustom = true,
  List<String> tags = const ['veg'],
}) {
  return FoodItemModel(
    id: id,
    name: name,
    imagePath: 'assets/images/foods/salad.jpg',
    imageSource: 'asset',
    isCustom: isCustom,
    tags: tags,
    kcalPer100g: 100,
    proteinPer100g: 10,
    fatPer100g: 5,
    carbsPer100g: 8,
    sugarG: 1,
    sodiumMg: 50,
    calciumMg: 20,
    ironMg: 1,
    fibreG: 2,
    vitamins: const {},
    defaultPortionG: 100,
    satietyScore: 0.5,
    satietyMinutes: 90,
    glycemicProfile: 'medium',
    createdAt: DateTime(2025, 1, 1),
  );
}
