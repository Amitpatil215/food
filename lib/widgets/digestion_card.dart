import 'package:flutter/material.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/theme/app_theme.dart';
import 'package:intl/intl.dart';

/// Subtle digestion timeline card for Plan screen.
class DigestionCard extends StatelessWidget {
  const DigestionCard({
    super.key,
    required this.eatenAt,
    required this.info,
    required this.foodName,
  });

  final DateTime eatenAt;
  final DigestionInfo info;
  final String foodName;

  @override
  Widget build(BuildContext context) {
    final timeFmt = DateFormat.jm();
    final hungerFmt = DateFormat.jm();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                color: digestionDotColor(info.phase),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${timeFmt.format(eatenAt)} · ${_phaseLabel(info.phase)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 14,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(info.message, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(
                    'Hunger likely ~${hungerFmt.format(info.nextHunger)} · $foodName',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _phaseLabel(DigestionPhase phase) => switch (phase) {
        DigestionPhase.active => 'Digesting',
        DigestionPhase.windingDown => 'Winding down',
        DigestionPhase.done => 'Digested',
      };
}
