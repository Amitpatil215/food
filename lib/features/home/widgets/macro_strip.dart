import 'package:flutter/material.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/providers/date_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/providers/settings_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/macro_card.dart';
import 'package:provider/provider.dart';

/// Swipeable macro cards with dot indicator.
class MacroStrip extends StatefulWidget {
  const MacroStrip({super.key});

  @override
  State<MacroStrip> createState() => _MacroStripState();
}

class _MacroStripState extends State<MacroStrip> {
  final _pageController = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _openPlan(BuildContext context) {
    context.read<DateProvider>().selectToday();
    context.read<LogProvider>().loadForDate(DateTime.now());
    context.read<NavigationProvider>().goToPlan();
  }

  @override
  Widget build(BuildContext context) {
    final macros = context.watch<LogProvider>().dailyMacros;
    final goals = context.watch<SettingsProvider>();

    final cards = _macroDefs(macros, goals);

    return Column(
      children: [
        SizedBox(
          height: 148,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => _page = i),
            itemCount: cards.length,
            itemBuilder: (_, i) {
              final c = cards[i];
              return MacroCard(
                label: c.label,
                value: c.value,
                goal: c.goal,
                color: c.color,
                unit: c.unit,
                onTap: () => _openPlan(context),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(cards.length, (i) {
            final active = i == _page;
            return Container(
              width: active ? 8 : 6,
              height: active ? 8 : 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active ? AppColors.accent : AppColors.border,
              ),
            );
          }),
        ),
      ],
    );
  }

  List<_MacroDef> _macroDefs(DailyMacros m, SettingsProvider g) => [
        _MacroDef('Calories', m.kcal, g.kcalGoal, AppColors.kcal, 'kcal'),
        _MacroDef('Protein', m.protein, g.proteinGoal, AppColors.protein, 'g'),
        _MacroDef('Fat', m.fat, g.fatGoal, AppColors.fat, 'g'),
        _MacroDef('Carbs', m.carbs, g.carbsGoal, AppColors.carbs, 'g'),
      ];
}

class _MacroDef {
  const _MacroDef(this.label, this.value, this.goal, this.color, this.unit);
  final String label;
  final double value;
  final double goal;
  final Color color;
  final String unit;
}
