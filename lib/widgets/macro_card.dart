import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Swipeable macro card for Home (value / goal + progress bar).
class MacroCard extends StatelessWidget {
  const MacroCard({
    super.key,
    required this.label,
    required this.value,
    required this.goal,
    required this.color,
    required this.unit,
    this.onTap,
  });

  final String label;
  final double value;
  final double goal;
  final Color color;
  final String unit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final progress = goal <= 0 ? 0.0 : (value / goal).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      value.round().toString(),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: color,
                            fontSize: 32,
                          ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(unit, style: Theme.of(context).textTheme.bodySmall),
                    ),
                    const Spacer(),
                    Text(
                      '/ ${goal.round()}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: AppColors.border,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
