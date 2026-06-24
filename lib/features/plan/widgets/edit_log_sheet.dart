import 'package:flutter/material.dart';
import 'package:food/data/constants/meal_type.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/portion_stepper.dart';
import 'package:provider/provider.dart';

/// Bottom sheet to edit portion and reassign meal for a log entry.
class EditLogSheet extends StatefulWidget {
  const EditLogSheet({
    super.key,
    required this.entry,
    required this.food,
  });

  final LogEntryModel entry;
  final FoodItemModel food;

  @override
  State<EditLogSheet> createState() => _EditLogSheetState();
}

class _EditLogSheetState extends State<EditLogSheet> {
  late double _grams;
  late String _meal;

  @override
  void initState() {
    super.initState();
    _grams = widget.entry.portionGrams;
    _meal = widget.entry.mealType;
  }

  Future<void> _save() async {
    final log = context.read<LogProvider>();
    if (_grams != widget.entry.portionGrams) {
      await log.updatePortion(widget.entry.id, _grams);
    }
    if (_meal != widget.entry.mealType) {
      await log.updateMeal(widget.entry.id, _meal);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final kcal = widget.food.kcalForPortion(_grams).round();

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.food.name,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            '$kcal kcal',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.accent,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          PortionStepper(grams: _grams, onChanged: (g) => setState(() => _grams = g)),
          const SizedBox(height: 20),
          Text('Meal', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: MealType.all.map((meal) {
              final selected = _meal == meal;
              return ChoiceChip(
                label: Text(MealType.labels[meal] ?? meal),
                selected: selected,
                onSelected: (_) => setState(() => _meal = meal),
                selectedColor: AppColors.accent.withOpacity(0.3),
                labelStyle: TextStyle(
                  color: selected ? AppColors.accent : AppColors.textPrimary,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
