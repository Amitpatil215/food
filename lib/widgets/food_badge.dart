import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Category badge for food detail (High protein, Veg, etc.).
class FoodBadge extends StatelessWidget {
  const FoodBadge({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accent.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.accent,
              fontSize: 11,
            ),
      ),
    );
  }
}

String tagToLabel(String tag) => switch (tag) {
      'high_protein' => 'High protein',
      'low_carb' => 'Low carb',
      'veg' => 'Veg',
      _ => tag,
};
