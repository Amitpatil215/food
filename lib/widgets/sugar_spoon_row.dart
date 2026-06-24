import 'package:flutter/material.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/core/sugar_spoon_layout.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/sugar_spoon_icon.dart';

/// Sugar grams + teaspoon count with WHO-limit spoon visualizer.
class SugarSpoonRow extends StatelessWidget {
  const SugarSpoonRow({
    super.key,
    required this.sugarGrams,
    this.whoLimitTsp = 6,
    this.showWhoContext = true,
  });

  final double sugarGrams;
  final double whoLimitTsp;
  final bool showWhoContext;

  @override
  Widget build(BuildContext context) {
    final tsp = sugarToTsp(sugarGrams);
    final slots = layoutSugarSpoons(tsp, limitTsp: whoLimitTsp);
    final overLimit = tsp > whoLimitTsp;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Sugar', style: Theme.of(context).textTheme.titleMedium),
            const Spacer(),
            Text(
              '${sugarGrams.toStringAsFixed(1)}g = ${formatTsp(sugarGrams)} tsp',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: overLimit ? AppColors.sugarOver : null,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final slot in slots) SugarSpoonIcon(slot: slot),
          ],
        ),
        if (showWhoContext) ...[
          const SizedBox(height: 8),
          Text(
            'WHO daily limit: ${whoLimitTsp.round()} tsp',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
        if (overLimit) ...[
          const SizedBox(height: 4),
          Text(
            '${(tsp - whoLimitTsp).toStringAsFixed(1)} tsp over daily limit',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.sugarOver,
                  fontSize: 11,
                ),
          ),
        ],
      ],
    );
  }
}
