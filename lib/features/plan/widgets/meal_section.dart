import 'package:flutter/material.dart';
import 'package:food/data/constants/meal_type.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/features/plan/widgets/meal_log_row.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:provider/provider.dart';

class MealSection extends StatelessWidget {
  const MealSection({
    super.key,
    required this.mealType,
    required this.entries,
    required this.logDate,
    required this.dateKey,
  });

  final String mealType;
  final List<LogEntryModel> entries;
  final DateTime logDate;
  final String dateKey;

  String get _label => MealType.labels[mealType] ?? mealType;

  void _onAdd(BuildContext context) {
    context.read<NavigationProvider>().goToSearchForMeal(
          date: logDate,
          mealType: mealType,
        );
  }

  Future<void> _onReorder(BuildContext context, int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) newIndex--;
    final ids = entries.map((e) => e.id).toList();
    final id = ids.removeAt(oldIndex);
    ids.insert(newIndex, id);
    await context.read<LogProvider>().reorderMeal(dateKey, mealType, ids);
  }

  Future<void> _onDelete(BuildContext context, String entryId) async {
    await context.read<LogProvider>().deleteLog(entryId);
  }

  @override
  Widget build(BuildContext context) {
    final foods = context.watch<FoodProvider>();
    final resolved = <({LogEntryModel entry, FoodItemModel food})>[];
    for (final entry in entries) {
      final food = foods.getById(entry.foodItemId);
      if (food != null) resolved.add((entry: entry, food: food));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _label,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add, color: AppColors.accent),
                tooltip: 'Add to $_label',
                onPressed: () => _onAdd(context),
              ),
            ],
          ),
        ),
        if (resolved.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Nothing logged. Tap + to add.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          )
        else
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            onReorder: (o, n) => _onReorder(context, o, n),
            children: [
              for (var i = 0; i < resolved.length; i++)
                MealLogRow(
                  key: ValueKey(resolved[i].entry.id),
                  dragIndex: i,
                  entry: resolved[i].entry,
                  food: resolved[i].food,
                  logDate: logDate,
                  onDelete: () => _onDelete(context, resolved[i].entry.id),
                ),
            ],
          ),
        const Divider(height: 1, color: AppColors.border),
      ],
    );
  }
}
