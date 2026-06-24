import 'package:flutter/material.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_image.dart';

/// Compact food card — shared by Home rows and Search grid.
class CompactFoodCard extends StatelessWidget {
  const CompactFoodCard({
    super.key,
    required this.food,
    this.onTap,
    this.onAdd,
    this.imageHeight = 100,
  });

  final FoodItemModel food;
  final VoidCallback? onTap;
  final VoidCallback? onAdd;
  final double imageHeight;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                FoodImage(
                  path: food.imagePath,
                  source: food.imageSource,
                  height: imageHeight,
                  width: double.infinity,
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
    );
  }
}

/// Search grid layout matching [CompactFoodCard] proportions.
abstract final class SearchFoodGrid {
  static const crossAxisCount = 3;
  static const spacing = 10.0;
  static const aspectRatio = 0.72;

  static SliverGridDelegate get delegate =>
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: aspectRatio,
      );
}
