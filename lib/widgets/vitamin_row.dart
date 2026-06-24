import 'package:flutter/material.dart';
import 'package:food/core/vitamin_info.dart';
import 'package:food/theme/app_theme.dart';

/// Vitamin/mineral row with % RDA bar and body-function label.
class VitaminRow extends StatelessWidget {
  const VitaminRow({
    super.key,
    required this.info,
    required this.amount,
  });

  final VitaminInfo info;
  final double amount;

  @override
  Widget build(BuildContext context) {
    final pct = info.percentOfRda(amount);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(info.label, style: Theme.of(context).textTheme.bodySmall),
          ),
          SizedBox(
            width: 64,
            child: Text(
              '${_fmt(amount)} ${info.unit}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          SizedBox(
            width: 72,
            child: Text(
              info.bodyFunction,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: pct.clamp(0, 1),
                minHeight: 6,
                backgroundColor: AppColors.border,
                color: info.barColor,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '${(pct * 100).round()}%',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }

  String _fmt(double v) =>
      v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);
}
