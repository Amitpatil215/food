/// Summed macros for a single day.
class DailyMacros {
  const DailyMacros({
    required this.kcal,
    required this.protein,
    required this.fat,
    required this.carbs,
  });

  final double kcal;
  final double protein;
  final double fat;
  final double carbs;

  static const zero = DailyMacros(kcal: 0, protein: 0, fat: 0, carbs: 0);

  DailyMacros operator +(DailyMacros other) => DailyMacros(
        kcal: kcal + other.kcal,
        protein: protein + other.protein,
        fat: fat + other.fat,
        carbs: carbs + other.carbs,
      );
}
