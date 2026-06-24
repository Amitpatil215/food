import 'package:flutter/material.dart';
import 'package:food/features/food_detail/food_detail_screen.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/widgets/compact_food_card.dart';
import 'package:provider/provider.dart';

/// Compact horizontal food card for Home sections.
class HomeFoodCard extends StatelessWidget {
  const HomeFoodCard({
    super.key,
    required this.foodId,
    this.onAdd,
  });

  final String foodId;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final food = context.watch<FoodProvider>().getById(foodId);
    if (food == null) return const SizedBox.shrink();

    return SizedBox(
      width: 140,
      child: CompactFoodCard(
        food: food,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FoodDetailScreen(foodId: foodId),
          ),
        ),
        onAdd: onAdd,
      ),
    );
  }
}

Future<void> quickAddFood(BuildContext context, String foodId) async {
  final log = context.read<LogProvider>();
  final food = context.read<FoodProvider>();
  final item = food.getById(foodId);
  if (item == null) return;

  await log.addLog(foodItemId: foodId, date: DateTime.now());
  await food.refresh();

  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Added ${item.name} to today')),
  );
}
