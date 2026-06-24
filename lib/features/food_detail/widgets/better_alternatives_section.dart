import 'package:flutter/material.dart';
import 'package:food/core/food_alternatives.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/features/food_detail/food_detail_screen.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/widgets/compact_food_card.dart';
import 'package:provider/provider.dart';

/// Horizontal row of healthier swap suggestions for food detail.
class BetterAlternativesSection extends StatelessWidget {
  const BetterAlternativesSection({
    super.key,
    required this.food,
    this.logDate,
    this.loggedAt,
  });

  final FoodItemModel food;
  final DateTime? logDate;
  final DateTime? loggedAt;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    final alternatives = buildBetterAlternatives(
      food: food,
      all: provider.foods,
      getById: provider.getById,
    );

    if (alternatives.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Consider consuming this instead',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'Similar foods with better protein, satiety, or sugar profile.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 188,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: alternatives.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) {
              final alt = alternatives[i];
              return SizedBox(
                width: 140,
                child: CompactFoodCard(
                  food: alt,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FoodDetailScreen(
                        foodId: alt.id,
                        logDate: logDate,
                        loggedAt: loggedAt,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
