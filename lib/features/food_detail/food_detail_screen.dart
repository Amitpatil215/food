import 'package:flutter/material.dart';
import 'package:food/core/meal_time.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/core/vitamin_info.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_badge.dart';
import 'package:food/widgets/food_image.dart';
import 'package:food/widgets/macro_tile_row.dart';
import 'package:food/widgets/portion_stepper.dart';
import 'package:food/widgets/satiety_bar.dart';
import 'package:food/widgets/sugar_spoon_row.dart';
import 'package:food/features/food_detail/widgets/better_alternatives_section.dart';
import 'package:food/widgets/vitamin_row.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

/// Full food detail with live portion scaling and log CTA.
class FoodDetailScreen extends StatefulWidget {
  const FoodDetailScreen({
    super.key,
    required this.foodId,
    this.logDate,
    this.loggedAt,
  });

  final String foodId;
  final DateTime? logDate;
  final DateTime? loggedAt;

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  double _portionG = 100;
  bool _logging = false;

  @override
  void initState() {
    super.initState();
    final food = context.read<FoodProvider>().getById(widget.foodId);
    _portionG = food?.defaultPortionG ?? 100;
  }

  DateTime get _targetDate {
    final nav = context.read<NavigationProvider>();
    final d = widget.logDate ?? nav.pendingLogDate ?? DateTime.now();
    return DateTime(d.year, d.month, d.day);
  }

  bool get _isToday {
    final now = DateTime.now();
    return _targetDate.year == now.year &&
        _targetDate.month == now.month &&
        _targetDate.day == now.day;
  }

  DateTime get _loggedAt {
    if (widget.loggedAt != null) return widget.loggedAt!;
    return defaultLogTimeForDay(_targetDate);
  }

  String get _logLabel {
    if (_isToday) {
      return 'Log at ${formatTimelineTime(_loggedAt)}';
    }
    final fmt = DateFormat('EEE d');
    return 'Log to ${fmt.format(_targetDate)}';
  }

  Future<void> _logFood(FoodItemModel food) async {
    setState(() => _logging = true);
    final log = context.read<LogProvider>();
    final foodProvider = context.read<FoodProvider>();
    final nav = context.read<NavigationProvider>();
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final hadPlanContext = widget.logDate != null || nav.hasPendingLog;

    try {
      await log.addLog(
        foodItemId: food.id,
        date: _targetDate,
        portionGrams: _portionG,
        loggedAt: _loggedAt,
      );
      await foodProvider.refresh();
      nav.clearPendingLog();
      if (!mounted) return;
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text('Logged ${food.name}')),
      );
      if (hadPlanContext) nav.goToPlan();
    } finally {
      if (mounted) setState(() => _logging = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final food = context.watch<FoodProvider>().getById(widget.foodId);

    return Scaffold(
      appBar: AppBar(title: Text(food?.name ?? 'Food')),
      body: food == null
          ? const Center(child: Text('Food not found'))
          : _DetailBody(
              food: food,
              portionG: _portionG,
              logLabel: _logLabel,
              logging: _logging,
              logDate: widget.logDate,
              loggedAt: widget.loggedAt,
              onPortionChanged: (g) => setState(() => _portionG = g),
              onLog: () => _logFood(food),
            ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({
    required this.food,
    required this.portionG,
    required this.logLabel,
    required this.logging,
    this.logDate,
    this.loggedAt,
    required this.onPortionChanged,
    required this.onLog,
  });

  final FoodItemModel food;
  final double portionG;
  final String logLabel;
  final bool logging;
  final DateTime? logDate;
  final DateTime? loggedAt;
  final ValueChanged<double> onPortionChanged;
  final VoidCallback onLog;

  @override
  Widget build(BuildContext context) {
    final scale = portionG / 100;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: FoodImage(
            path: food.imagePath,
            source: food.imageSource,
            height: 220,
            width: double.infinity,
          ),
        ),
        const SizedBox(height: 16),
        Text(food.name, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: food.tags
              .map((t) => FoodBadge(label: tagToLabel(t)))
              .toList(),
        ),
        const SizedBox(height: 16),
        MacroTileRow(
          kcal: food.kcalForPortion(portionG),
          protein: food.proteinForPortion(portionG),
          fat: food.fatForPortion(portionG),
          carbs: food.carbsForPortion(portionG),
        ),
        const SizedBox(height: 24),
        Text('Portion', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        PortionStepper(grams: portionG, onChanged: onPortionChanged),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SugarSpoonRow(
              sugarGrams: food.sugarForPortion(portionG),
              showWhoContext: false,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SatietyBar(
              score: food.satietyScore,
              minutesRemaining: food.satietyMinutesForPortion(portionG),
              subtitle: satietyReason(food),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Vitamins & minerals',
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                for (final entry in food.vitamins.entries)
                  if (vitaminCatalog.containsKey(entry.key))
                    VitaminRow(
                      info: vitaminCatalog[entry.key]!,
                      amount: entry.value * scale,
                    ),
                _MineralRow('Calcium', food.calciumMg * scale, 'mg'),
                _MineralRow('Iron', food.ironMg * scale, 'mg'),
                _MineralRow('Sodium', food.sodiumMg * scale, 'mg'),
                _MineralRow('Fibre', food.fibreG * scale, 'g'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        BetterAlternativesSection(
          food: food,
          logDate: logDate,
          loggedAt: loggedAt,
        ),
        FilledButton(
          onPressed: logging ? null : onLog,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.accent,
            minimumSize: const Size.fromHeight(52),
          ),
          child: Text(logging ? 'Logging...' : logLabel),
        ),
      ],
    );
  }
}

class _MineralRow extends StatelessWidget {
  const _MineralRow(this.label, this.value, this.unit);

  final String label;
  final double value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final text = value == value.roundToDouble()
        ? '${value.round()} $unit'
        : '${value.toStringAsFixed(1)} $unit';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: Theme.of(context).textTheme.bodySmall)),
          Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
