import 'package:flutter/material.dart';
import 'package:food/core/sugar_spoon_layout.dart';
import 'package:food/theme/app_theme.dart';

/// Teaspoon visual — empty, partial, or full; green (ok) or red (over limit).
class SugarSpoonIcon extends StatelessWidget {
  const SugarSpoonIcon({super.key, required this.slot});

  final SugarSpoonSlot slot;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(22, 26),
      painter: _SpoonPainter(slot: slot),
    );
  }
}

class _SpoonPainter extends CustomPainter {
  _SpoonPainter({required this.slot});

  final SugarSpoonSlot slot;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final bowl = Rect.fromLTWH(w * 0.08, h * 0.42, w * 0.72, h * 0.5);
    final bowlPath = Path()..addOval(bowl);

    final handle = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.58, h * 0.02, w * 0.1, h * 0.52),
      const Radius.circular(2),
    );
    final handlePath = Path()
      ..addRRect(handle)
      ..transform(Matrix4.rotationZ(-0.35).storage);

    final outline = Paint()
      ..color = AppColors.textSecondary.withOpacity(0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final fillColor = slot.isExcess ? AppColors.sugarOver : AppColors.sugarOk;

    if (slot.kind == SugarSpoonSlotKind.empty) {
      canvas.drawPath(bowlPath, outline);
      canvas.drawPath(handlePath, outline);
      return;
    }

    final fill = slot.kind == SugarSpoonSlotKind.full ? 1.0 : slot.fill.clamp(0.05, 1.0);
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, bowl.bottom - bowl.height * fill, w, h));
    canvas.drawPath(
      bowlPath,
      Paint()..color = fillColor,
    );
    canvas.restore();

    canvas.drawPath(bowlPath, outline);
    canvas.drawPath(
      handlePath,
      Paint()
        ..color = fillColor.withOpacity(0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _SpoonPainter old) => old.slot != slot;
}
