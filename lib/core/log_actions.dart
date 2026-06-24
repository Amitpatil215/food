import 'package:flutter/material.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/core/meal_time.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:provider/provider.dart';

/// Adds a food to the log at the current time (or noon on other days).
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

  final day = nav.pendingLogDate ?? DateTime.now();
  final loggedAt = defaultLogTimeForDay(day);
  final hadPending = nav.hasPendingLog;

  await log.addLog(
    foodItemId: foodId,
    date: day,
    loggedAt: loggedAt,
  );
  await food.refresh();
  nav.clearPendingLog();

  if (!context.mounted) return;

  final dayLabel = isSameCalendarDay(day, DateTime.now())
      ? 'today'
      : formatLogDate(day);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        'Logged ${item.name} at ${formatTimelineTime(loggedAt)} ($dayLabel)',
      ),
    ),
  );

  if (hadPending && returnToPlanWhenPending) {
    nav.goToPlan();
  }
}

bool isSameCalendarDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
