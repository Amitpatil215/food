import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/core/vitamin_info.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/body_impact_card.dart';
import 'package:food/widgets/insight_disclaimer.dart';
import 'package:food/widgets/satiety_bar.dart';
import 'package:food/widgets/sugar_spoon_row.dart';
import 'package:food/widgets/vitamin_row.dart';

/// Daily insight cards: body impact, satiety, sugar, vitamins.
class PlanInsightsSection extends StatelessWidget {
  const PlanInsightsSection({
    super.key,
    required this.logs,
    required this.macros,
    required this.kcalGoal,
    required this.isToday,
  });

  final List<ResolvedLog> logs;
  final DailyMacros macros;
  final double kcalGoal;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    if (logs.isEmpty) return const SizedBox.shrink();

    final surplus = calorieSurplus(macros, kcalGoal);
    final sugar = totalSugarGrams(logs);
    final satiety = computeDailySatiety(logs, DateTime.now());
    final vitamins = aggregateVitamins(logs);
    final minerals = aggregateMinerals(logs);
    final vitaminKeys = vitamins.keys
        .where((k) => vitaminCatalog.containsKey(k) && vitamins[k]! > 0)
        .toList()
      ..sort();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          BodyImpactCard(surplusKcal: surplus),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SatietyBar(
                score: isToday ? satiety.score : 0,
                minutesRemaining: isToday ? satiety.minutesRemaining : 0,
                subtitle: isToday ? satiety.note : 'Satiety tracking is for today.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SugarSpoonRow(sugarGrams: sugar),
            ),
          ),
          if (vitaminKeys.isNotEmpty || !minerals.isEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vitamins & minerals',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    for (final key in vitaminKeys)
                      VitaminRow(
                        info: vitaminCatalog[key]!,
                        amount: vitamins[key]!,
                      ),
                    if (minerals.calciumMg > 0)
                      _MineralVitaminRow(
                        label: 'Calcium',
                        amount: minerals.calciumMg,
                        unit: 'mg',
                        rda: RdaValues.calcium,
                        bodyFunction: 'Bones, teeth',
                        barColor: AppColors.accent,
                      ),
                    if (minerals.ironMg > 0)
                      _MineralVitaminRow(
                        label: 'Iron',
                        amount: minerals.ironMg,
                        unit: 'mg',
                        rda: RdaValues.iron,
                        bodyFunction: 'Blood, energy',
                        barColor: AppColors.protein,
                      ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
          const InsightDisclaimer(),
        ],
      ),
    );
  }
}

class _MineralVitaminRow extends StatelessWidget {
  const _MineralVitaminRow({
    required this.label,
    required this.amount,
    required this.unit,
    required this.rda,
    required this.bodyFunction,
    required this.barColor,
  });

  final String label;
  final double amount;
  final String unit;
  final double rda;
  final String bodyFunction;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final info = VitaminInfo(
      key: label,
      label: label,
      unit: unit,
      rda: rda,
      bodyFunction: bodyFunction,
      barColor: barColor,
    );
    return VitaminRow(info: info, amount: amount);
  }
}
