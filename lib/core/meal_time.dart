import 'package:food/data/constants/meal_type.dart';

/// Meal window boundaries (local time).
abstract final class MealWindows {
  static const breakfastEnd = 11 * 60; // 11:00
  static const lunchEnd = 16 * 60; // 16:00
  static const dinnerEnd = 21 * 60; // 21:00
}

int _minutesOfDay(DateTime time) => time.hour * 60 + time.minute;

/// Derives meal bucket from clock time (for subtle labels + DB sync).
String mealTypeForTime(DateTime time) {
  final m = _minutesOfDay(time);
  if (m < MealWindows.breakfastEnd) return MealType.breakfast;
  if (m < MealWindows.lunchEnd) return MealType.lunch;
  if (m < MealWindows.dinnerEnd) return MealType.dinner;
  return MealType.snacks;
}

String mealLabelForTime(DateTime time) =>
    MealType.labels[mealTypeForTime(time)] ?? mealTypeForTime(time);

/// Default log timestamp when adding food from Plan / Search.
DateTime defaultLogTimeForDay(DateTime day) {
  final now = DateTime.now();
  final d = DateTime(day.year, day.month, day.day);
  if (isSameCalendarDay(d, now)) return now;
  return DateTime(d.year, d.month, d.day, 12, 0);
}

bool isSameCalendarDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

DateTime combineDayAndTime(DateTime day, DateTime time) =>
    DateTime(day.year, day.month, day.day, time.hour, time.minute);
