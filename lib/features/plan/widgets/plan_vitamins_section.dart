import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/core/vitamin_info.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/insight_disclaimer.dart';
import 'package:food/widgets/vitamin_row.dart';

/// Daily vitamin & mineral aggregate (shown after lunch in meal list).
class PlanVitaminsSection extends StatelessWidget {
  const PlanVitaminsSection({super.key, required this.logs});

  final List<ResolvedLog> logs;

  @override
  Widget build(BuildContext context) {
    if (logs.isEmpty) return const SizedBox.shrink();

    final vitamins = aggregateVitamins(logs);
    final minerals = aggregateMinerals(logs);
    final vitaminKeys = vitamins.keys
        .where((k) => vitaminCatalog.containsKey(k) && vitamins[k]! > 0)
        .toList()
      ..sort();

    if (vitaminKeys.isEmpty && minerals.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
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
