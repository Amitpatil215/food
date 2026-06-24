/// Meal slots for log entries.
abstract final class MealType {
  static const breakfast = 'breakfast';
  static const lunch = 'lunch';
  static const dinner = 'dinner';
  static const snacks = 'snacks';

  static const all = [breakfast, lunch, dinner, snacks];

  static const labels = {
    breakfast: 'Breakfast',
    lunch: 'Lunch',
    dinner: 'Dinner',
    snacks: 'Snacks',
  };
}
