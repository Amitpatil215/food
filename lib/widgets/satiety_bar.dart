import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Fullness progress bar with time estimate.
class SatietyBar extends StatelessWidget {
  const SatietyBar({
    super.key,
    required this.score,
    required this.minutesRemaining,
    this.subtitle,
  });

  /// 0–1 satiety score.
  final double score;
  final int minutesRemaining;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final hours = minutesRemaining / 60;
    final timeLabel = hours >= 1
        ? 'Full ~${hours.toStringAsFixed(1)}h more'
        : 'Full ~$minutesRemaining min more';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Satiety', style: Theme.of(context).textTheme.titleMedium),
            const Spacer(),
            Text(timeLabel, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: score.clamp(0, 1),
            minHeight: 8,
            backgroundColor: AppColors.border,
            color: AppColors.carbs,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
        ],
      ],
    );
  }
}
