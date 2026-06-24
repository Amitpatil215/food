import 'package:flutter/material.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/features/food_detail/food_detail_screen.dart';
import 'package:food/features/plan/widgets/edit_log_sheet.dart';
import 'package:food/theme/app_theme.dart';

class MealLogRow extends StatelessWidget {
  const MealLogRow({
    super.key,
    required this.dragIndex,
    required this.entry,
    required this.food,
    required this.logDate,
    required this.onDelete,
  });

  final int dragIndex;
  final LogEntryModel entry;
  final FoodItemModel food;
  final DateTime logDate;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final kcal = food.kcalForPortion(entry.portionGrams).round();

    return Dismissible(
      key: ValueKey('dismiss-${entry.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red.shade900,
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        title: Text(food.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('${entry.portionGrams.round()}g'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$kcal kcal',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.accent,
                  ),
            ),
            IconButton(
              icon: const Icon(Icons.edit_outlined, size: 20),
              onPressed: () => showEditLogSheet(context, entry: entry, food: food),
            ),
            ReorderableDragStartListener(
              index: dragIndex,
              child: const Icon(Icons.drag_handle, color: AppColors.textSecondary),
            ),
          ],
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FoodDetailScreen(
              foodId: food.id,
              logDate: logDate,
              mealType: entry.mealType,
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showEditLogSheet(
  BuildContext context, {
  required LogEntryModel entry,
  required FoodItemModel food,
}) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => EditLogSheet(entry: entry, food: food),
  );
}
