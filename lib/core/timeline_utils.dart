import 'package:food/core/meal_time.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:intl/intl.dart';

/// Sort day's entries chronologically.
List<LogEntryModel> sortEntriesByTime(List<LogEntryModel> entries) {
  final copy = [...entries];
  copy.sort((a, b) {
    final byTime = a.loggedAt.compareTo(b.loggedAt);
    if (byTime != 0) return byTime;
    return a.sortOrder.compareTo(b.sortOrder);
  });
  return copy;
}

String formatTimelineTime(DateTime time) => DateFormat.jm().format(time);

String mealLabelForEntry(LogEntryModel entry) =>
    mealLabelForTime(entry.loggedAt);

const timelineNudgeMinutes = 15;

/// Shifts log time by [deltaMinutes], clamped to the same calendar day.
DateTime shiftLogTime(DateTime current, int deltaMinutes, DateTime day) {
  final nudged = current.add(Duration(minutes: deltaMinutes));
  final start = DateTime(day.year, day.month, day.day);
  final end = DateTime(day.year, day.month, day.day, 23, 59);
  if (nudged.isBefore(start)) return start;
  if (nudged.isAfter(end)) return end;
  return nudged;
}
