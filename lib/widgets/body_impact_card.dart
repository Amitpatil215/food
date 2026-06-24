import 'package:flutter/material.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/insight_disclaimer.dart';

/// Daily body impact card with silhouette and surplus gauge.
class BodyImpactCard extends StatelessWidget {
  const BodyImpactCard({
    super.key,
    required this.surplusKcal,
  });

  final double surplusKcal;

  @override
  Widget build(BuildContext context) {
    final fatG = estFatStoredG(surplusKcal);
    final verdict = bodyVerdict(surplusKcal);
    final gauge = (surplusKcal / 800).clamp(-1.0, 1.0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Today's body impact",
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 80,
                  height: 120,
                  child: CustomPaint(
                    painter: _SilhouettePainter(
                      bellyScale: fatG.clamp(0, 5) / 5,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Est. fat stored: +${fatG.toStringAsFixed(1)}g',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        'Surplus: ${surplusKcal >= 0 ? '+' : ''}${surplusKcal.round()}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Verdict: ${bodyVerdictLabel(verdict)}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.accent,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('deficit', style: Theme.of(context).textTheme.bodySmall),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (gauge + 1) / 2,
                        minHeight: 6,
                        backgroundColor: AppColors.border,
                        color: AppColors.fat,
                      ),
                    ),
                  ),
                ),
                Text('surplus', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 8),
            const InsightDisclaimer(),
          ],
        ),
      ),
    );
  }
}

class _SilhouettePainter extends CustomPainter {
  _SilhouettePainter({required this.bellyScale});

  final double bellyScale;

  @override
  void paint(Canvas canvas, Size size) {
    final body = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final cx = size.width / 2;
    canvas.drawCircle(Offset(cx, 18), 14, body);
    canvas.drawLine(Offset(cx, 32), Offset(cx, 75), body);
    canvas.drawLine(Offset(cx, 45), Offset(cx - 22, 65), body);
    canvas.drawLine(Offset(cx, 45), Offset(cx + 22, 65), body);
    canvas.drawLine(Offset(cx, 75), Offset(cx - 18, 110), body);
    canvas.drawLine(Offset(cx, 75), Offset(cx + 18, 110), body);

    final belly = Paint()..color = AppColors.fat.withOpacity(0.3 + bellyScale * 0.5);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, 68),
        width: 28 + bellyScale * 16,
        height: 20 + bellyScale * 12,
      ),
      belly,
    );
  }

  @override
  bool shouldRepaint(covariant _SilhouettePainter old) =>
      old.bellyScale != bellyScale;
}
