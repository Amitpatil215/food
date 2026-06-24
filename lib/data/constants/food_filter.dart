/// Search filter chip identifiers (stackable except `all`).
abstract final class FoodFilter {
  static const all = 'all';
  static const highProtein = 'high_protein';
  static const lowCarb = 'low_carb';
  static const veg = 'veg';
  static const recent = 'recent';

  static const chipLabels = {
    all: 'All',
    highProtein: 'High protein',
    lowCarb: 'Low carb',
    veg: 'Veg',
    recent: 'Recent',
  };

  static const chipOrder = [all, highProtein, lowCarb, veg, recent];
}
