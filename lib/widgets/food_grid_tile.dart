import 'package:flutter/material.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_image.dart';

class FoodGridTile extends StatelessWidget {
  const FoodGridTile({
    super.key,
    required this.food,
    this.onTap,
    this.onAdd,
  });

  final FoodItemModel food;
  final VoidCallback? onTap;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FoodImage(
                    path: food.imagePath,
                    source: food.imageSource,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                  if (onAdd != null)
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: Material(
                        color: AppColors.accent,
                        shape: const CircleBorder(),
                        child: InkWell(
                          onTap: onAdd,
                          customBorder: const CircleBorder(),
                          child: const Padding(
                            padding: EdgeInsets.all(6),
                            child: Icon(Icons.add, color: Colors.white, size: 20),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${food.kcalForPortion(food.defaultPortionG).round()} kcal',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.accent),
                  ),
                  Text(
                    '${food.defaultPortionG.round()}g • '
                    '${food.proteinForPortion(food.defaultPortionG).round()}g protein',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
