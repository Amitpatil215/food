import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/widgets/digestion_card.dart';

/// Digestion timeline cards shown after a meal section (today only).
class DigestionStrip extends StatelessWidget {
  const DigestionStrip({super.key, required this.logs});

  final List<ResolvedLog> logs;

  @override
  Widget build(BuildContext context) {
    if (logs.isEmpty) return const SizedBox.shrink();

    final sorted = [...logs]..sort(
        (a, b) => a.entry.loggedAt.compareTo(b.entry.loggedAt),
      );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Column(
        children: [
          for (final r in sorted)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: DigestionCard(
                eatenAt: r.entry.loggedAt,
                info: digestionFor(r.entry, r.food),
                foodName: r.food.name,
              ),
            ),
        ],
      ),
    );
  }
}
