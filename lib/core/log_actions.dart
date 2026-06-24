import 'package:flutter/material.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/data/constants/meal_type.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:provider/provider.dart';

/// Adds a food to the log, honoring Plan→Search pending date/meal if set.
Future<void> addFoodToLog(
  BuildContext context,
  String foodId, {
  bool returnToPlanWhenPending = true,
}) async {
  final nav = context.read<NavigationProvider>();
  final log = context.read<LogProvider>();
  final food = context.read<FoodProvider>();
  final item = food.getById(foodId);
  if (item == null) return;

  final date = nav.pendingLogDate ?? DateTime.now();
  final meal = nav.pendingMealType ?? MealType.breakfast;
  final hadPending = nav.hasPendingLog;

  await log.addLog(foodItemId: foodId, date: date, mealType: meal);
  await food.refresh();
  nav.clearPendingLog();

  if (!context.mounted) return;

  final dayLabel = isSameCalendarDay(date, DateTime.now())
      ? 'today'
      : formatLogDate(date);
  final mealLabel = MealType.labels[meal] ?? meal;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Added ${item.name} to $mealLabel ($dayLabel)')),
  );

  if (hadPending && returnToPlanWhenPending) {
    nav.goToPlan();
  }
}

bool isSameCalendarDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
