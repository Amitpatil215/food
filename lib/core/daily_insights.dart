import 'package:food/core/nutrition_utils.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';

/// Log entry paired with its food catalog item.
typedef ResolvedLog = ({LogEntryModel entry, FoodItemModel food});

/// Daily satiety aggregate with time decay (today only).
class DailySatiety {
  const DailySatiety({
    required this.score,
    required this.minutesRemaining,
    required this.note,
  });

  final double score;
  final int minutesRemaining;
  final String note;
}

List<ResolvedLog> resolveLogs(
  List<LogEntryModel> entries,
  FoodItemModel? Function(String id) lookup,
) {
  final out = <ResolvedLog>[];
  for (final entry in entries) {
    final food = lookup(entry.foodItemId);
    if (food != null) out.add((entry: entry, food: food));
  }
  return out;
}

double totalSugarGrams(List<ResolvedLog> logs) => logs.fold(
      0.0,
      (sum, r) => sum + r.food.sugarForPortion(r.entry.portionGrams),
    );

double calorieSurplus(DailyMacros macros, double kcalGoal) =>
    macros.kcal - kcalGoal;

Map<String, double> aggregateVitamins(List<ResolvedLog> logs) {
  final totals = <String, double>{};
  for (final r in logs) {
    final scale = r.entry.portionGrams / 100;
    for (final e in r.food.vitamins.entries) {
      totals[e.key] = (totals[e.key] ?? 0) + e.value * scale;
    }
  }
  return totals;
}

class MineralTotals {
  const MineralTotals({
    required this.calciumMg,
    required this.ironMg,
    required this.sodiumMg,
    required this.fibreG,
  });

  final double calciumMg;
  final double ironMg;
  final double sodiumMg;
  final double fibreG;

  bool get isEmpty =>
      calciumMg <= 0 && ironMg <= 0 && sodiumMg <= 0 && fibreG <= 0;
}

MineralTotals aggregateMinerals(List<ResolvedLog> logs) {
  var calcium = 0.0;
  var iron = 0.0;
  var sodium = 0.0;
  var fibre = 0.0;
  for (final r in logs) {
    final scale = r.entry.portionGrams / 100;
    calcium += r.food.calciumMg * scale;
    iron += r.food.ironMg * scale;
    sodium += r.food.sodiumMg * scale;
    fibre += r.food.fibreG * scale;
  }
  return MineralTotals(
    calciumMg: calcium,
    ironMg: iron,
    sodiumMg: sodium,
    fibreG: fibre,
  );
}

DailySatiety computeDailySatiety(List<ResolvedLog> logs, DateTime now) {
  if (logs.isEmpty) {
    return const DailySatiety(
      score: 0,
      minutesRemaining: 0,
      note: 'Log food to track fullness.',
    );
  }

  var bestScore = 0.0;
  var bestMinutes = 0;

  for (final r in logs) {
    final totalMin = r.food.satietyMinutesForPortion(r.entry.portionGrams);
    if (totalMin <= 0) continue;
    final end = r.entry.loggedAt.add(Duration(minutes: totalMin));
    if (!now.isBefore(end)) continue;

    final remaining = end.difference(now).inMinutes;
    final fraction = remaining / totalMin;
    final score = (r.food.satietyScore * fraction).clamp(0.0, 1.0);
    if (remaining > bestMinutes) {
      bestMinutes = remaining;
      bestScore = score;
    }
  }

  return DailySatiety(
    score: bestScore,
    minutesRemaining: bestMinutes,
    note: _satietyDailyNote(logs),
  );
}

String _satietyDailyNote(List<ResolvedLog> logs) {
  ResolvedLog? best;
  var bestMetric = -1.0;
  for (final r in logs) {
    final scale = r.entry.portionGrams / 100;
    final metric = r.food.proteinPer100g * scale + r.food.fibreG * scale;
    if (metric > bestMetric) {
      bestMetric = metric;
      best = r;
    }
  }
  return best != null ? satietyReason(best.food) : satietyReason(logs.first.food);
}

bool isSameCalendarDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
