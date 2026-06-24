import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/core/meal_time.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/data/constants/meal_type.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/features/plan/widgets/meal_section_header.dart';
import 'package:food/features/plan/widgets/timeline_log_row.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:provider/provider.dart';

/// Chronological food log grouped by meal windows.
class DayTimeline extends StatelessWidget {
  const DayTimeline({
    super.key,
    required this.entries,
    required this.logDate,
  });

  final List<LogEntryModel> entries;
  final DateTime logDate;

  @override
  Widget build(BuildContext context) {
    final foods = context.watch<FoodProvider>();
    final sorted = sortEntriesByTime(entries);
    final resolved = resolveLogs(sorted, foods.getById);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            onPressed: () => context
                .read<NavigationProvider>()
                .goToSearchForDay(date: logDate),
            icon: const Icon(Icons.add),
            label: const Text('Log food'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
        if (resolved.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Nothing logged yet. Tap Log food to add an entry at the current time.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          )
        else
          ...MealType.all.expand((meal) {
            final section = _sectionFor(resolved, meal);
            if (section.isEmpty) return <Widget>[];
            return [
              MealSectionHeader(label: MealType.labels[meal] ?? meal),
              ...section.map(
                (r) => TimelineLogRow(
                  key: ValueKey(r.entry.id),
                  entry: r.entry,
                  food: r.food,
                  logDate: logDate,
                ),
              ),
            ];
          }),
      ],
    );
  }

  List<ResolvedLog> _sectionFor(List<ResolvedLog> logs, String meal) =>
      logs.where((r) => mealTypeForTime(r.entry.loggedAt) == meal).toList();
}
