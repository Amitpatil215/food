import 'package:flutter/material.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/features/food_detail/food_detail_screen.dart';
import 'package:food/features/plan/widgets/edit_log_sheet.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_image.dart';
import 'package:food/widgets/time_nudge_buttons.dart';
import 'package:provider/provider.dart';

class TimelineLogRow extends StatelessWidget {
  const TimelineLogRow({
    super.key,
    required this.entry,
    required this.food,
    required this.logDate,
  });

  final LogEntryModel entry;
  final FoodItemModel food;
  final DateTime logDate;

  @override
  Widget build(BuildContext context) {
    final log = context.read<LogProvider>();
    final kcal = food.kcalForPortion(entry.portionGrams).round();
    final time = formatTimelineTime(entry.loggedAt);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Dismissible(
        key: ValueKey('dismiss-${entry.id}'),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => log.deleteLog(entry.id),
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: Colors.red.shade900,
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          ),
          child: const Icon(Icons.delete_outline, color: Colors.white),
        ),
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => FoodDetailScreen(
                  foodId: food.id,
                  logDate: logDate,
                  loggedAt: entry.loggedAt,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  FoodImage(
                    path: food.imagePath,
                    source: food.imageSource,
                    width: 56,
                    height: 56,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          food.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$time · ${entry.portionGrams.round()}g',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                                fontSize: 11,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$kcal kcal',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.accent,
                              ),
                        ),
                      ],
                    ),
                  ),
                  TimeNudgeButtons(
                    onUp: () => log.nudgeEntryTime(
                      entry.id,
                      -timelineNudgeMinutes,
                    ),
                    onDown: () => log.nudgeEntryTime(
                      entry.id,
                      timelineNudgeMinutes,
                    ),
                  ),
                  TextButton(
                    onPressed: () => showEditLogSheet(
                      context,
                      entry: entry,
                      food: food,
                      logDate: logDate,
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.accent,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: const Size(0, 36),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Edit'),
                  ),
                ],
              ),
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
  required DateTime logDate,
}) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => EditLogSheet(
      entry: entry,
      food: food,
      logDate: logDate,
    ),
  );
}
