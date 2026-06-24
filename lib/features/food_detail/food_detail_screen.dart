import 'package:flutter/material.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_image.dart';
import 'package:provider/provider.dart';

/// Food detail screen — expanded in Phase 8.
class FoodDetailScreen extends StatelessWidget {
  const FoodDetailScreen({super.key, required this.foodId});

  final String foodId;

  @override
  Widget build(BuildContext context) {
    final food = context.watch<FoodProvider>().getById(foodId);

    return Scaffold(
      appBar: AppBar(title: Text(food?.name ?? 'Food')),
      body: food == null
          ? const Center(child: Text('Food not found'))
          : _Preview(food: food),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.food});

  final FoodItemModel food;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: FoodImage(
            path: food.imagePath,
            source: food.imageSource,
            height: 200,
            width: double.infinity,
          ),
        ),
        const SizedBox(height: 16),
        Text(food.name, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(
          '${food.kcalForPortion(food.defaultPortionG).round()} kcal per '
          '${food.defaultPortionG.round()}g',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.accent,
              ),
        ),
        const SizedBox(height: 24),
        Text(
          'Full detail view — Phase 8',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
