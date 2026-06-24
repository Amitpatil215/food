import 'package:flutter/material.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/theme/app_theme.dart';

/// Sugar grams + teaspoon count with spoon icons.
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
    final filled = tsp.ceil().clamp(0, 8);
    final partial = tsp - tsp.floor();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Sugar', style: Theme.of(context).textTheme.titleMedium),
            const Spacer(),
            Text(
              '${sugarGrams.toStringAsFixed(1)}g = ${formatTsp(sugarGrams)} tsp',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: List.generate(filled.clamp(0, 6), (i) {
            final isPartial = i == filled - 1 && partial > 0 && partial < 1;
            return Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Icon(
                Icons.restaurant,
                size: 22,
                color: isPartial
                    ? AppColors.accent.withOpacity(0.5)
                    : AppColors.accent,
              ),
            );
          }),
        ),
        if (showWhoContext) ...[
          const SizedBox(height: 6),
          Text(
            'WHO daily limit: ${whoLimitTsp.round()} tsp',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}
