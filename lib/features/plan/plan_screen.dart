import 'package:flutter/material.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/providers/date_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/features/plan/widgets/date_strip.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/features/plan/widgets/plan_insight_carousel.dart';
import 'package:food/features/plan/widgets/plan_day_list.dart';
import 'package:food/features/plan/widgets/plan_empty_day.dart';
import 'package:food/providers/settings_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_grid_skeleton.dart';
import 'package:food/widgets/macro_tile_row.dart';
import 'package:provider/provider.dart';

class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key});

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  DateProvider? _dateProvider;

  @override
  void initState() {
    super.initState();
    _dateProvider = context.read<DateProvider>();
    _dateProvider!.addListener(_onDateChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadFor(_dateProvider!.selectedDate);
    });
  }

  @override
  void dispose() {
    _dateProvider?.removeListener(_onDateChanged);
    super.dispose();
  }

  void _onDateChanged() {
    _loadFor(_dateProvider!.selectedDate);
  }

  void _loadFor(DateTime date) {
    context.read<LogProvider>().loadForDate(date);
  }

  @override
  Widget build(BuildContext context) {
    final dateProv = context.watch<DateProvider>();
    final log = context.watch<LogProvider>();
    final settings = context.watch<SettingsProvider>();
    final dateKey = formatLogDate(dateProv.selectedDate);
    final macros = log.loadedDate == dateKey ? log.dailyMacros : null;
    final entries = log.loadedDate == dateKey
        ? log.entries
        : const <LogEntryModel>[];

    return Scaffold(
      appBar: AppBar(title: const Text('Plan')),
      body: log.isLoading && macros == null
          ? ListView(
              children: const [
                DateStrip(),
                SizedBox(height: 12),
                MacroTileRowSkeleton(),
                SizedBox(height: 24),
              ],
            )
          : RefreshIndicator(
              color: AppColors.accent,
              onRefresh: () => log.loadForDate(dateProv.selectedDate),
              child: ListView(
                children: [
                  const DateStrip(),
                  const SizedBox(height: 12),
                  if (macros != null) ...[
                    MacroTileRow(
                      kcal: macros.kcal,
                      protein: macros.protein,
                      fat: macros.fat,
                      carbs: macros.carbs,
                    ),
                    const SizedBox(height: 12),
                    PlanInsightCarousel(
                      entries: entries,
                      macros: macros,
                      kcalGoal: settings.kcalGoal,
                      isToday: isSameCalendarDay(
                        dateProv.selectedDate,
                        DateTime.now(),
                      ),
                    ),
                  ]
                  else if (log.error != null)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(log.error!, textAlign: TextAlign.center),
                    ),
                  const SizedBox(height: 16),
                  if (entries.isEmpty) const PlanEmptyDay(),
                  if (macros != null)
                    PlanDayList(
                      entries: entries,
                      logDate: dateProv.selectedDate,
                      dateKey: dateKey,
                    ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }
}
