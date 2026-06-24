import 'dart:async';

import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/core/meal_time.dart' hide isSameCalendarDay;
import 'package:food/core/timeline_digestion.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/data/constants/meal_type.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/features/plan/widgets/meal_section_header.dart';
import 'package:food/features/plan/widgets/timeline_gap_insight.dart';
import 'package:food/features/plan/widgets/timeline_log_row.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:provider/provider.dart';

/// Chronological log with meal headers and digestion gap notes.
class DayTimeline extends StatefulWidget {
  const DayTimeline({
    super.key,
    required this.entries,
    required this.logDate,
  });

  final List<LogEntryModel> entries;
  final DateTime logDate;

  @override
  State<DayTimeline> createState() => _DayTimelineState();
}

class _DayTimelineState extends State<DayTimeline> {
  Timer? _refreshTimer;
  ResolvedLog? _priorLog;

  bool get _isToday => isSameCalendarDay(widget.logDate, DateTime.now());

  @override
  void initState() {
    super.initState();
    _loadPriorLog();
    if (_isToday) {
      _refreshTimer = Timer.periodic(
        const Duration(minutes: 1),
        (_) => setState(() {}),
      );
    }
  }

  @override
  void didUpdateWidget(DayTimeline oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.logDate != widget.logDate ||
        oldWidget.entries != widget.entries) {
      _loadPriorLog();
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadPriorLog() async {
    final foods = context.read<FoodProvider>();
    final log = context.read<LogProvider>();
    final sorted = sortEntriesByTime(widget.entries);

    final before = sorted.isNotEmpty
        ? sorted.first.loggedAt
        : (_isToday
            ? DateTime.now()
            : DateTime(
                widget.logDate.year,
                widget.logDate.month,
                widget.logDate.day,
                23,
                59,
              ));

    final entry = await log.lastEntryBefore(before);
    if (!mounted) return;

    ResolvedLog? prior;
    if (entry != null) {
      final food = foods.getById(entry.foodItemId);
      if (food != null) prior = (entry: entry, food: food);
    }

    setState(() => _priorLog = prior);
  }

  @override
  Widget build(BuildContext context) {
    final foods = context.watch<FoodProvider>();
    final sorted = sortEntriesByTime(widget.entries);
    final resolved = resolveLogs(sorted, foods.getById);
    final now = DateTime.now();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            onPressed: () => context
                .read<NavigationProvider>()
                .goToSearchForDay(date: widget.logDate),
            icon: const Icon(Icons.add),
            label: const Text('Log food'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
        if (resolved.isEmpty) ...[
          if (_isToday && _priorLog != null)
            TimelineGapInsight(
              copy: emptyDayInsight(now: now, priorEntry: _priorLog!)!,
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Nothing logged yet. Tap Log food to add an entry at the current time.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ] else
          ..._buildItems(resolved, now),
      ],
    );
  }

  List<Widget> _buildItems(List<ResolvedLog> resolved, DateTime now) {
    final chronological = [...resolved]
      ..sort((a, b) => a.entry.loggedAt.compareTo(b.entry.loggedAt));
    final widgets = <Widget>[];

    if (_isToday) {
      final beforeFirst = beforeFirstLogInsight(
        now: now,
        firstEntry: chronological.first,
        priorEntry: _priorLog,
      );
      if (beforeFirst != null) {
        widgets.add(TimelineGapInsight(copy: beforeFirst));
      }
    }

    String? currentMeal;
    for (var i = 0; i < chronological.length; i++) {
      final r = chronological[i];
      final meal = mealTypeForTime(r.entry.loggedAt);
      if (meal != currentMeal) {
        widgets.add(MealSectionHeader(label: MealType.labels[meal] ?? meal));
        currentMeal = meal;
      }

      widgets.add(TimelineLogRow(
        key: ValueKey(r.entry.id),
        entry: r.entry,
        food: r.food,
        logDate: widget.logDate,
      ));

      final next = i + 1 < chronological.length ? chronological[i + 1] : null;
      final gap = gapAfterEntry(
        after: r,
        beforeNext: next,
        isToday: _isToday,
        now: now,
        day: widget.logDate,
      );
      if (gap != null) {
        widgets.add(TimelineGapInsight(copy: gap));
      }
    }

    return widgets;
  }
}
