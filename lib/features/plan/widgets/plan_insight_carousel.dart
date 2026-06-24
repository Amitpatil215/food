import 'dart:async';

import 'package:flutter/material.dart';
import 'package:food/core/daily_insights.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/satiety_bar.dart';
import 'package:food/widgets/sugar_spoon_row.dart';
import 'package:provider/provider.dart';

/// Horizontal scroll of Sugar+Satiety · Body impact cards below macro stats.
class PlanInsightCarousel extends StatefulWidget {
  const PlanInsightCarousel({
    super.key,
    required this.entries,
    required this.macros,
    required this.kcalGoal,
    required this.isToday,
  });

  final List<LogEntryModel> entries;
  final DailyMacros macros;
  final double kcalGoal;
  final bool isToday;

  static const _cardWidth = 280.0;
  static const _cardHeight = 220.0;

  @override
  State<PlanInsightCarousel> createState() => _PlanInsightCarouselState();
}

class _PlanInsightCarouselState extends State<PlanInsightCarousel> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    if (widget.isToday) {
      _refreshTimer = Timer.periodic(
        const Duration(minutes: 1),
        (_) => setState(() {}),
      );
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lookup = context.read<FoodProvider>().getById;
    final logs = resolveLogs(widget.entries, lookup);
    final surplus = calorieSurplus(widget.macros, widget.kcalGoal);
    final sugar = totalSugarGrams(logs);
    final satiety = computeDailySatiety(logs, DateTime.now());

    return SizedBox(
      height: PlanInsightCarousel._cardHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        itemCount: 2,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) => SizedBox(
          width: PlanInsightCarousel._cardWidth,
          height: PlanInsightCarousel._cardHeight,
          child: switch (index) {
            0 => _InsightCard(
                child: _SugarSatietyCard(
                  sugarGrams: sugar,
                  score: widget.isToday ? satiety.score : 0,
                  minutesRemaining:
                      widget.isToday ? satiety.minutesRemaining : 0,
                  satietyNote: widget.isToday
                      ? satiety.note
                      : 'Satiety tracking is for today.',
                ),
              ),
            1 => _InsightCard(
                child: _CompactBodyImpact(surplusKcal: surplus),
              ),
            _ => const SizedBox.shrink(),
          },
        ),
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: child,
      ),
    );
  }
}

class _SugarSatietyCard extends StatelessWidget {
  const _SugarSatietyCard({
    required this.sugarGrams,
    required this.score,
    required this.minutesRemaining,
    required this.satietyNote,
  });

  final double sugarGrams;
  final double score;
  final int minutesRemaining;
  final String satietyNote;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SugarSpoonRow(sugarGrams: sugarGrams, showWhoContext: false),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(height: 1, color: AppColors.border),
        ),
        Expanded(
          child: SatietyBar(
            score: score,
            minutesRemaining: minutesRemaining,
            subtitle: satietyNote,
          ),
        ),
      ],
    );
  }
}

class _CompactBodyImpact extends StatelessWidget {
  const _CompactBodyImpact({required this.surplusKcal});

  final double surplusKcal;

  @override
  Widget build(BuildContext context) {
    final fatG = estFatStoredG(surplusKcal);
    final verdict = bodyVerdict(surplusKcal);
    final bellyScale = fatG.clamp(0, 5) / 5;

    return Row(
      children: [
        Expanded(
          child: CustomPaint(
            painter: _MiniSilhouettePainter(bellyScale: bellyScale),
            child: const SizedBox.expand(),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Today's body impact",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  'Est. fat: +${fatG.toStringAsFixed(1)}g',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Surplus: ${surplusKcal >= 0 ? '+' : ''}${surplusKcal.round()} kcal',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                Text(
                  bodyVerdictLabel(verdict),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniSilhouettePainter extends CustomPainter {
  _MiniSilhouettePainter({required this.bellyScale});

  final double bellyScale;

  @override
  void paint(Canvas canvas, Size size) {
    final body = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final cx = size.width / 2;
    final s = size.height / 130;

    canvas.drawCircle(Offset(cx, 16 * s), 12 * s, body);
    canvas.drawLine(Offset(cx, 28 * s), Offset(cx, 68 * s), body);
    canvas.drawLine(Offset(cx, 38 * s), Offset(cx - 20 * s, 58 * s), body);
    canvas.drawLine(Offset(cx, 38 * s), Offset(cx + 20 * s, 58 * s), body);
    canvas.drawLine(Offset(cx, 68 * s), Offset(cx - 16 * s, 108 * s), body);
    canvas.drawLine(Offset(cx, 68 * s), Offset(cx + 16 * s, 108 * s), body);

    final belly = Paint()
      ..color = AppColors.fat.withOpacity(0.3 + bellyScale * 0.5);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, 60 * s),
        width: (26 + bellyScale * 18) * s,
        height: (18 + bellyScale * 14) * s,
      ),
      belly,
    );
  }

  @override
  bool shouldRepaint(covariant _MiniSilhouettePainter old) =>
      old.bellyScale != bellyScale;
}
