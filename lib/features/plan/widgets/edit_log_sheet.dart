import 'package:flutter/material.dart';
import 'package:food/core/meal_time.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/portion_stepper.dart';
import 'package:provider/provider.dart';

/// Bottom sheet to edit portion and time for a log entry.
class EditLogSheet extends StatefulWidget {
  const EditLogSheet({
    super.key,
    required this.entry,
    required this.food,
    required this.logDate,
  });

  final LogEntryModel entry;
  final FoodItemModel food;
  final DateTime logDate;

  @override
  State<EditLogSheet> createState() => _EditLogSheetState();
}

class _EditLogSheetState extends State<EditLogSheet> {
  late double _grams;
  late TimeOfDay _time;

  @override
  void initState() {
    super.initState();
    _grams = widget.entry.portionGrams;
    _time = TimeOfDay.fromDateTime(widget.entry.loggedAt);
  }

  Future<void> _save() async {
    final log = context.read<LogProvider>();
    if (_grams != widget.entry.portionGrams) {
      await log.updatePortion(widget.entry.id, _grams);
    }
    final newAt = combineDayAndTime(widget.logDate, DateTime(
      widget.logDate.year,
      widget.logDate.month,
      widget.logDate.day,
      _time.hour,
      _time.minute,
    ));
    if (newAt != widget.entry.loggedAt) {
      await log.updateLoggedAt(widget.entry.id, newAt);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final kcal = widget.food.kcalForPortion(_grams).round();
    final preview = combineDayAndTime(widget.logDate, DateTime(
      widget.logDate.year,
      widget.logDate.month,
      widget.logDate.day,
      _time.hour,
      _time.minute,
    ));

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
          PortionStepper(
            grams: _grams,
            onChanged: (g) => setState(() => _grams = g),
          ),
          const SizedBox(height: 20),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('Time', style: Theme.of(context).textTheme.bodySmall),
            subtitle: Text(
              '${formatTimelineTime(preview)} · ${mealLabelForTime(preview)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            trailing: const Icon(Icons.schedule),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: _time,
              );
              if (picked != null) setState(() => _time = picked);
            },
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
