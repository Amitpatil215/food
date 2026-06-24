import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Section label between meal groups on the Plan timeline.
class MealSectionHeader extends StatelessWidget {
  const MealSectionHeader({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.accent,
                ),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Divider(color: AppColors.border)),
        ],
      ),
    );
  }
}
