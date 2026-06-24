import 'package:flutter/material.dart';
import 'package:food/data/constants/food_filter.dart';
import 'package:food/theme/app_theme.dart';

class FilterChipRow extends StatelessWidget {
  const FilterChipRow({
    super.key,
    required this.activeFilters,
    required this.onToggle,
  });

  final Set<String> activeFilters;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: FoodFilter.chipOrder.map((id) {
          final selected = activeFilters.contains(id);
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(FoodFilter.chipLabels[id]!),
              selected: selected,
              onSelected: (_) => onToggle(id),
              selectedColor: AppColors.accent.withOpacity(0.25),
              checkmarkColor: AppColors.accent,
              labelStyle: TextStyle(
                color: selected ? AppColors.accent : AppColors.textSecondary,
              ),
              side: BorderSide(
                color: selected ? AppColors.accent : AppColors.border,
              ),
              backgroundColor: AppColors.card,
            ),
          );
        }).toList(),
      ),
    );
  }
}
