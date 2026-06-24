import 'package:flutter/material.dart';
import 'package:food/config/home_sections.dart';
import 'package:food/features/home/widgets/home_food_card.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:provider/provider.dart';

/// Horizontal scrolling row of food cards for one Home section.
class FoodSectionRow extends StatelessWidget {
  const FoodSectionRow({super.key, required this.section});

  final HomeSection section;

  void _seeAll(BuildContext context) {
    final food = context.read<FoodProvider>();
    final nav = context.read<NavigationProvider>();
    food.clearFilters();
    if (section.searchFilter != null) {
      food.toggleFilter(section.searchFilter!);
    }
    nav.goToSearch(autofocus: false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          child: Row(
            children: [
              Text(section.title, style: Theme.of(context).textTheme.titleMedium),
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
            itemCount: section.foodIds.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => HomeFoodCard(
              foodId: section.foodIds[i],
              onAdd: () => quickAddFood(context, section.foodIds[i]),
            ),
          ),
        ),
      ],
    );
  }
}
