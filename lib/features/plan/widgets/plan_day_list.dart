import 'dart:async';

import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/data/constants/meal_type.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/features/plan/widgets/digestion_strip.dart';
import 'package:food/features/plan/widgets/meal_section.dart';
import 'package:food/features/plan/widgets/plan_insights_section.dart';
import 'package:food/providers/food_provider.dart';
import 'package:provider/provider.dart';

/// Meal sections with digestion strips and daily insight cards.
class PlanDayList extends StatefulWidget {
  const PlanDayList({
    super.key,
    required this.entries,
    required this.macros,
    required this.logDate,
    required this.dateKey,
    required this.kcalGoal,
  });

  final List<LogEntryModel> entries;
  final DailyMacros macros;
  final DateTime logDate;
  final String dateKey;
  final double kcalGoal;

  @override
  State<PlanDayList> createState() => _PlanDayListState();
}

class _PlanDayListState extends State<PlanDayList> {
  Timer? _refreshTimer;

  bool get _isToday => isSameCalendarDay(widget.logDate, DateTime.now());

  @override
  void initState() {
    super.initState();
    if (_isToday) {
      _refreshTimer = Timer.periodic(
        const Duration(minutes: 1),
        (_) => setState(() {}),
      );
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lookup = context.read<FoodProvider>().getById;
    final allResolved = resolveLogs(widget.entries, lookup);

    return Column(
      children: [
        for (final meal in MealType.all) ...[
          MealSection(
            mealType: meal,
            entries: widget.entries.where((e) => e.mealType == meal).toList(),
            logDate: widget.logDate,
            dateKey: widget.dateKey,
          ),
          if (_isToday)
            DigestionStrip(
              logs: allResolved.where((r) => r.entry.mealType == meal).toList(),
            ),
          if (meal == MealType.lunch)
            PlanInsightsSection(
              logs: allResolved,
              macros: widget.macros,
              kcalGoal: widget.kcalGoal,
              isToday: _isToday,
            ),
        ],
      ],
    );
  }
}
