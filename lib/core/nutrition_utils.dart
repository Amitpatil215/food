import 'package:flutter/material.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/theme/app_theme.dart';

/// Sugar grams → teaspoons (4g per tsp).
double sugarToTsp(double grams) => grams / 4;

String formatTsp(double grams) {
  final tsp = sugarToTsp(grams);
  return tsp == tsp.roundToDouble() ? '${tsp.round()}' : tsp.toStringAsFixed(1);
}

double estFatStoredG(double surplusKcal) =>
    surplusKcal <= 0 ? 0 : surplusKcal / 9;

enum BodyVerdict { deficit, maintaining, slightSurplus, surplus }

BodyVerdict bodyVerdict(double surplusKcal) {
  if (surplusKcal < -200) return BodyVerdict.deficit;
  if (surplusKcal.abs() <= 200) return BodyVerdict.maintaining;
  if (surplusKcal <= 400) return BodyVerdict.slightSurplus;
  return BodyVerdict.surplus;
}

String bodyVerdictLabel(BodyVerdict v) => switch (v) {
      BodyVerdict.deficit => 'Deficit',
      BodyVerdict.maintaining => 'Maintaining',
      BodyVerdict.slightSurplus => 'Slight surplus',
      BodyVerdict.surplus => 'Surplus',
    };

enum DigestionPhase { active, windingDown, done }

class DigestionInfo {
  const DigestionInfo({
    required this.phase,
    required this.message,
    required this.nextHunger,
  });

  final DigestionPhase phase;
  final String message;
  final DateTime nextHunger;
}

DigestionInfo digestionFor(LogEntryModel entry, FoodItemModel food) {
  final elapsed = DateTime.now().difference(entry.loggedAt);
  final minutes = elapsed.inMinutes;

  final activeWindow = switch (food.glycemicProfile) {
    'high' => 60,
    'low' => 120,
    _ => 90,
  };
  final windDownWindow = activeWindow + 60;

  final DigestionPhase phase;
  if (minutes < activeWindow) {
    phase = DigestionPhase.active;
  } else if (minutes < windDownWindow) {
    phase = DigestionPhase.windingDown;
  } else {
    phase = DigestionPhase.done;
  }

  final String message;
  if (food.proteinPer100g >= 12) {
    message = 'Protein breaking down in stomach. Glucose entering blood slowly.';
  } else if (food.carbsPer100g >= 20) {
    message = 'Carbs converting to glucose. Energy available soon.';
  } else {
    message = 'Food digesting. Nutrients absorbing into bloodstream.';
  }

  final nextHunger = entry.loggedAt.add(Duration(minutes: food.satietyMinutes));

  return DigestionInfo(
    phase: phase,
    message: message,
    nextHunger: nextHunger,
  );
}

Color digestionDotColor(DigestionPhase phase) => switch (phase) {
      DigestionPhase.active => AppColors.carbs,
      DigestionPhase.windingDown => AppColors.fat,
      DigestionPhase.done => AppColors.textSecondary,
    };

String satietyReason(FoodItemModel food) {
  if (food.proteinPer100g >= 10 && food.fibreG >= 3) {
    return 'Protein + fiber slow gastric emptying.';
  }
  if (food.fatPer100g >= 10) return 'Fat delays hunger signals.';
  return 'Mixed macros influence fullness duration.';
}

abstract final class PortionRules {
  static const minG = 10.0;
  static const snapPoints = [50.0, 100.0, 150.0, 200.0];

  static double stepUp(double current) {
    for (final p in snapPoints) {
      if (p > current) return p;
    }
    return current + 50;
  }

  static double stepDown(double current) {
    for (var i = snapPoints.length - 1; i >= 0; i--) {
      final p = snapPoints[i];
      if (current > p) return p;
      if (current == p && i > 0) return snapPoints[i - 1];
    }
    return minG;
  }
}
