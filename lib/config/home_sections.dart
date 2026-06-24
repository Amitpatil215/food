import 'package:food/data/constants/food_filter.dart';

/// Home screen section → food ID lists (see assets/data/foods.json).
class HomeSection {
  const HomeSection({
    required this.title,
    required this.foodIds,
    this.searchFilter,
  });

  final String title;
  final List<String> foodIds;
  final String? searchFilter;
}

const homeSections = [
  HomeSection(
    title: 'Quick add',
    foodIds: [
      'paneer-butter-masala',
      'scrambled-eggs',
      'dal-tadka',
      'chapati',
      'banana',
    ],
  ),
  HomeSection(
    title: 'High protein',
    foodIds: [
      'paneer-butter-masala',
      'scrambled-eggs',
      'chicken-curry',
      'dal-tadka',
      'yogurt',
      'oats',
    ],
    searchFilter: FoodFilter.highProtein,
  ),
  HomeSection(
    title: 'Low cal',
    foodIds: ['salad', 'idli', 'yogurt', 'jeera-rice', 'banana'],
    searchFilter: FoodFilter.lowCarb,
  ),
  HomeSection(
    title: 'Veg',
    foodIds: [
      'paneer-butter-masala',
      'dal-tadka',
      'chapati',
      'idli',
      'dosa',
      'salad',
      'paratha',
    ],
    searchFilter: FoodFilter.veg,
  ),
];
