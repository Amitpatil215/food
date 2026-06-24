import 'package:flutter/material.dart';
import 'package:food/features/food_detail/food_detail_screen.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_image.dart';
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
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FoodDetailScreen(foodId: foodId),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  FoodImage(
                    path: food.imagePath,
                    source: food.imageSource,
                    height: 100,
                    width: 140,
                  ),
                  if (onAdd != null)
                    Positioned(
                      right: 6,
                      bottom: 6,
                      child: Material(
                        color: AppColors.accent,
                        shape: const CircleBorder(),
                        child: InkWell(
                          onTap: onAdd,
                          customBorder: const CircleBorder(),
                          child: const Padding(
                            padding: EdgeInsets.all(5),
                            child: Icon(Icons.add, color: Colors.white, size: 18),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      food.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${food.kcalForPortion(food.defaultPortionG).round()} kcal',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.accent,
                            fontSize: 11,
                          ),
                    ),
                    Text(
                      '${food.defaultPortionG.round()}g • '
                      '${food.proteinForPortion(food.defaultPortionG).round()}g protein',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 10,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
