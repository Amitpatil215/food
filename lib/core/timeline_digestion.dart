import 'package:food/core/daily_insights.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/core/timeline_utils.dart';

/// Subtle digestion copy shown between timeline food rows.
class TimelineGapCopy {
  const TimelineGapCopy({
    required this.message,
    this.subline,
    this.phase,
    this.isLive = false,
  });

  final String message;
  final String? subline;
  final DigestionPhase? phase;
  final bool isLive;
}

TimelineGapCopy? beforeFirstLogInsight({
  required DateTime now,
  required ResolvedLog firstEntry,
  ResolvedLog? priorEntry,
}) {
  if (!now.isBefore(firstEntry.entry.loggedAt)) return null;

  if (priorEntry != null) {
    final gap = now.difference(priorEntry.entry.loggedAt);
    return TimelineGapCopy(
      message: _messageSincePriorMeal(gap, priorEntry),
      subline: _sublineSincePriorMeal(gap, priorEntry, now),
      isLive: true,
    );
  }

  return const TimelineGapCopy(
    message: 'Before your first log — body drawing on stored energy.',
    isLive: true,
  );
}

/// Insight when today has no logs yet, based on the most recent prior meal.
TimelineGapCopy? emptyDayInsight({
  required DateTime now,
  required ResolvedLog priorEntry,
}) {
  final gap = now.difference(priorEntry.entry.loggedAt);
  return TimelineGapCopy(
    message: _messageSincePriorMeal(gap, priorEntry),
    subline: _sublineSincePriorMeal(gap, priorEntry, now),
    phase: gap.inHours >= 3 ? DigestionPhase.done : DigestionPhase.windingDown,
    isLive: true,
  );
}

TimelineGapCopy? gapAfterEntry({
  required ResolvedLog after,
  required ResolvedLog? beforeNext,
  required bool isToday,
  required DateTime now,
  required DateTime day,
}) {
  final portion = after.entry.portionGrams;
  final fullUntil = after.entry.loggedAt.add(
    Duration(minutes: after.food.satietyMinutesForPortion(portion)),
  );
  final gapEnd = beforeNext?.entry.loggedAt ??
      DateTime(day.year, day.month, day.day, 23, 59);
  final gapMinutes = gapEnd.difference(after.entry.loggedAt).inMinutes;

  if (gapMinutes < 15) return null;

  if (!isToday) {
    return _pastDayGap(after, beforeNext, fullUntil, gapMinutes);
  }

  if (now.isBefore(after.entry.loggedAt)) return null;

  final digestion = digestionFor(after.entry, after.food);
  final inWindow = !now.isAfter(gapEnd);
  final isLastMeal = beforeNext == null;

  if (inWindow) {
    return _liveGap(
      after,
      digestion,
      fullUntil,
      now,
      isLastMeal,
    );
  }

  return TimelineGapCopy(
    message: 'Energy absorbed before next log.',
    phase: DigestionPhase.done,
  );
}

TimelineGapCopy _liveGap(
  ResolvedLog after,
  DigestionInfo digestion,
  DateTime fullUntil,
  DateTime now,
  bool isLastMeal,
) {
  final fullFmt = formatTimelineTime(fullUntil);
  final since = now.difference(after.entry.loggedAt);

  if (isLastMeal && since.inHours >= 3 && now.isAfter(fullUntil)) {
    return TimelineGapCopy(
      message:
          '${_formatDuration(since)} since ${after.food.name} — stomach mostly empty, energy from storage.',
      phase: DigestionPhase.done,
      isLive: true,
    );
  }

  if (now.isBefore(fullUntil)) {
    return TimelineGapCopy(
      message: digestion.message,
      subline: 'Full until ~$fullFmt',
      phase: digestion.phase,
      isLive: true,
    );
  }

  if (isLastMeal) {
    return TimelineGapCopy(
      message:
          '${digestion.message} ${_hoursSinceLabel(since)} since ${after.food.name}.',
      phase: DigestionPhase.windingDown,
      isLive: true,
    );
  }

  return TimelineGapCopy(
    message: '${digestion.message} Fullness fading.',
    phase: DigestionPhase.windingDown,
    isLive: true,
  );
}

TimelineGapCopy _pastDayGap(
  ResolvedLog after,
  ResolvedLog? beforeNext,
  DateTime fullUntil,
  int gapMinutes,
) {
  final digestion = digestionFor(after.entry, after.food);
  if (beforeNext == null) {
    return TimelineGapCopy(
      message: 'After ${after.food.name} — digestion completed.',
      subline: 'Was full until ~${formatTimelineTime(fullUntil)}',
      phase: DigestionPhase.done,
    );
  }

  if (gapMinutes >= 120) {
    return TimelineGapCopy(
      message:
          '${gapMinutes ~/ 60}h between logs — stomach emptied, blood sugar stabilised.',
      phase: digestion.phase,
    );
  }

  return TimelineGapCopy(
    message: 'Between logs · ${digestion.message}',
    phase: digestion.phase,
  );
}

String _messageSincePriorMeal(Duration gap, ResolvedLog prior) {
  final name = prior.food.name;
  final time = formatTimelineTime(prior.entry.loggedAt);
  final label = _formatDuration(gap);

  if (gap.inHours >= 10) {
    return '$label since $name ($time) — extended fast, body on glycogen and fat stores.';
  }
  if (gap.inHours >= 6) {
    return '$label since $name ($time) — overnight fast, stomach empty.';
  }
  if (gap.inHours >= 3) {
    return '$label since $name — prior meal digested, stored energy in use.';
  }
  return '$label since $name — still processing prior meal.';
}

String? _sublineSincePriorMeal(Duration gap, ResolvedLog prior, DateTime now) {
  final fullUntil = prior.entry.loggedAt.add(
    Duration(
      minutes: prior.food.satietyMinutesForPortion(prior.entry.portionGrams),
    ),
  );
  if (now.isBefore(fullUntil) && gap.inHours < 3) {
    return 'Still full from ${prior.food.name} until ~${formatTimelineTime(fullUntil)}';
  }
  return null;
}

String _formatDuration(Duration d) {
  final hours = d.inHours;
  final mins = d.inMinutes % 60;
  if (hours >= 1) return mins > 0 ? '${hours}h ${mins}m' : '${hours}h';
  return '${d.inMinutes}m';
}

String _hoursSinceLabel(Duration since) {
  if (since.inHours >= 1) return '${since.inHours}h';
  return '${since.inMinutes}m';
}
