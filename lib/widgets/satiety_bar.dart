import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Fullness ring with time estimate and optional note.
class SatietyBar extends StatelessWidget {
  const SatietyBar({
    super.key,
    required this.score,
    required this.minutesRemaining,
    this.subtitle,
  });

  /// 0–1 satiety score.
  final double score;
  final int minutesRemaining;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final clamped = score.clamp(0.0, 1.0);
    final timeLabel = _timeLabel(minutesRemaining);
    final fullness = _fullnessLabel(clamped);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FullnessRing(score: clamped),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Satiety',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  Text(timeLabel, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                fullness,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _fullnessColor(clamped),
                      fontWeight: FontWeight.w600,
                    ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
              ],
            ],
          ),
        ),
      ],
    );
  }

  String _timeLabel(int minutes) {
    if (minutes <= 0) return 'No fullness';
    final hours = minutes / 60;
    return hours >= 1
        ? 'Full ~${hours.toStringAsFixed(1)}h more'
        : 'Full ~$minutes min more';
  }

  String _fullnessLabel(double score) {
    if (score < 0.2) return 'Hungry';
    if (score < 0.45) return 'Light';
    if (score < 0.7) return 'Satisfied';
    return 'Full';
  }

  Color _fullnessColor(double score) {
    if (score < 0.2) return AppColors.textSecondary;
    if (score < 0.45) return AppColors.fat;
    if (score < 0.7) return AppColors.carbs;
    return AppColors.accent;
  }
}

class _FullnessRing extends StatelessWidget {
  const _FullnessRing({required this.score});

  final double score;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: CustomPaint(
        painter: _RingPainter(score: score),
        child: Center(
          child: Text(
            '${(score * 100).round()}%',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.score});

  final double score;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;
    const stroke = 5.0;

    final track = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    final fill = Paint()
      ..color = score < 0.2
          ? AppColors.textSecondary
          : score < 0.45
              ? AppColors.fat
              : score < 0.7
                  ? AppColors.carbs
                  : AppColors.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, track);
    if (score > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -3.14159 / 2,
        2 * 3.14159 * score,
        false,
        fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.score != score;
}
