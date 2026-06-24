import 'package:flutter/material.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/widgets/empty_state.dart';
import 'package:provider/provider.dart';

/// Shown on Plan when no food is logged for the selected day.
class PlanEmptyDay extends StatelessWidget {
  const PlanEmptyDay({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.restaurant_outlined,
      title: 'Nothing logged yet',
      message: 'Tap Log food below to add an entry at the current time.',
      actionLabel: 'Log food',
      onAction: () => context.read<NavigationProvider>().goToSearchForDay(
            date: DateTime.now(),
          ),
    );
  }
}
