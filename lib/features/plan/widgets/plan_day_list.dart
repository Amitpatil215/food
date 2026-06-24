import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/features/plan/widgets/day_timeline.dart';
import 'package:food/features/plan/widgets/plan_vitamins_section.dart';
import 'package:food/providers/food_provider.dart';
import 'package:provider/provider.dart';

/// Timeline log list with vitamins footer.
class PlanDayList extends StatelessWidget {
  const PlanDayList({
    super.key,
    required this.entries,
    required this.logDate,
  });

  final List<LogEntryModel> entries;
  final DateTime logDate;

  @override
  Widget build(BuildContext context) {
    final lookup = context.read<FoodProvider>().getById;
    final resolved = resolveLogs(entries, lookup);

    return Column(
      children: [
        DayTimeline(
          entries: entries,
          logDate: logDate,
        ),
        PlanVitaminsSection(logs: resolved),
      ],
    );
  }
}
