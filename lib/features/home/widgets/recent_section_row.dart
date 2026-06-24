import 'package:flutter/material.dart';
import 'package:food/data/constants/food_filter.dart';
import 'package:food/features/home/widgets/home_food_card.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:provider/provider.dart';

/// Horizontal row of recently logged foods. Hidden when there are no logs yet.
class RecentSectionRow extends StatelessWidget {
  const RecentSectionRow({super.key});

  void _seeAll(BuildContext context) {
    final food = context.read<FoodProvider>();
    final nav = context.read<NavigationProvider>();
    food.clearFilters();
    food.toggleFilter(FoodFilter.recent);
    nav.goToSearch(autofocus: false);
  }

  @override
  Widget build(BuildContext context) {
    final recentIds = context.watch<FoodProvider>().recentFoodIds;
    if (recentIds.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          child: Row(
            children: [
              Text('Recent', style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              TextButton(
                onPressed: () => _seeAll(context),
                child: const Text('See all'),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 188,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: recentIds.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => HomeFoodCard(
              foodId: recentIds[i],
              onAdd: () => quickAddFood(context, recentIds[i]),
            ),
          ),
        ),
      ],
    );
  }
}
