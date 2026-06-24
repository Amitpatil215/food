import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Compact macro tile used on Plan daily summary.
class MacroTile extends StatelessWidget {
  const MacroTile({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    this.unit = 'g',
  });

  final String label;
  final double value;
  final Color color;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(
              value.round().toString(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: color),
            ),
            const SizedBox(height: 2),
            Text(
              unit == 'g' ? label : unit,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Row of 4 macro tiles (kcal, protein, fat, carbs).
class MacroTileRow extends StatelessWidget {
  const MacroTileRow({
    super.key,
    required this.kcal,
    required this.protein,
    required this.fat,
    required this.carbs,
  });

  final double kcal;
  final double protein;
  final double fat;
  final double carbs;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          MacroTile(label: 'kcal', value: kcal, color: AppColors.kcal, unit: 'kcal'),
          const SizedBox(width: 8),
          MacroTile(label: 'protein', value: protein, color: AppColors.protein),
          const SizedBox(width: 8),
          MacroTile(label: 'fat', value: fat, color: AppColors.fat),
          const SizedBox(width: 8),
          MacroTile(label: 'carbs', value: carbs, color: AppColors.carbs),
        ],
      ),
    );
  }
}
