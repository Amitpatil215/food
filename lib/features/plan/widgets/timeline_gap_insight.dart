import 'package:flutter/material.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/core/timeline_digestion.dart';
import 'package:food/theme/app_theme.dart';

/// Subtle digestion note between food rows on the Plan timeline.
class TimelineGapInsight extends StatelessWidget {
  const TimelineGapInsight({super.key, required this.copy});

  final TimelineGapCopy copy;

  @override
  Widget build(BuildContext context) {
    final dotColor = copy.phase != null
        ? digestionDotColor(copy.phase!)
        : AppColors.textSecondary;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 2, 24, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: copy.isLive ? dotColor : dotColor.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  copy.message,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                        height: 1.35,
                      ),
                ),
                if (copy.subline != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    copy.subline!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: copy.isLive
                              ? AppColors.accent.withOpacity(0.85)
                              : AppColors.textSecondary,
                          fontSize: 10,
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
