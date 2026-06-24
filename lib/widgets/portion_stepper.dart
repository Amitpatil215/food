import 'package:flutter/material.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/theme/app_theme.dart';

/// − / grams / + portion control with snap points.
class PortionStepper extends StatelessWidget {
  const PortionStepper({
    super.key,
    required this.grams,
    required this.onChanged,
  });

  final double grams;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _StepButton(
          icon: Icons.remove,
          onPressed: grams <= PortionRules.minG
              ? null
              : () => onChanged(PortionRules.stepDown(grams)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            '${grams.round()}g',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 28),
          ),
        ),
        _StepButton(
          icon: Icons.add,
          onPressed: () => onChanged(PortionRules.stepUp(grams)),
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
