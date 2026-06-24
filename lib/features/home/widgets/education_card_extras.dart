import 'package:flutter/material.dart';
import 'package:food/core/food_education.dart';
import 'package:food/features/home/widgets/education_rich_text.dart';
import 'package:food/theme/app_theme.dart';

class EducationCardOrgan extends StatelessWidget {
  const EducationCardOrgan({super.key, required this.card});

  final FoodEducationCard card;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: card.accent.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(card.icon ?? Icons.favorite, color: card.accent, size: 28),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                card.organName ?? '',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: card.accent,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                card.category,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              EducationRichText(phrases: card.phrases),
            ],
          ),
        ),
      ],
    );
  }
}

class EducationCardMindful extends StatelessWidget {
  const EducationCardMindful({super.key, required this.card});

  final FoodEducationCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.self_improvement, size: 16, color: card.accent),
            const SizedBox(width: 6),
            Text(
              card.category.toUpperCase(),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
                color: card.accent,
              ),
            ),
          ],
        ),
        const Spacer(),
        Expanded(
          child: EducationRichText(
            phrases: card.phrases,
            baseSize: 14,
            lineHeight: 1.45,
          ),
        ),
      ],
    );
  }
}

class EducationCardCompare extends StatelessWidget {
  const EducationCardCompare({super.key, required this.card});

  final FoodEducationCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          card.category,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: card.accent,
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _CompareBox(
              label: card.compareLeftLabel ?? '',
              value: card.compareLeft ?? '',
              highlight: true,
              color: card.accent,
            )),
            const SizedBox(width: 8),
            Expanded(child: _CompareBox(
              label: card.compareRightLabel ?? '',
              value: card.compareRight ?? '',
              highlight: false,
              color: AppColors.textSecondary,
            )),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: EducationRichText(phrases: card.phrases, baseSize: 12),
        ),
      ],
    );
  }
}

class _CompareBox extends StatelessWidget {
  const _CompareBox({
    required this.label,
    required this.value,
    required this.highlight,
    required this.color,
  });

  final String label;
  final String value;
  final bool highlight;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: highlight ? color.withOpacity(0.12) : AppColors.border.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: highlight ? color.withOpacity(0.35) : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: highlight ? color : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class EducationCardInsight extends StatelessWidget {
  const EducationCardInsight({super.key, required this.card});

  final FoodEducationCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (card.icon != null) Icon(card.icon, size: 18, color: card.accent),
            if (card.icon != null) const SizedBox(width: 6),
            Text(
              card.category,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: card.accent,
              ),
            ),
          ],
        ),
        const Spacer(),
        Expanded(
          child: EducationRichText(phrases: card.phrases, baseSize: 14),
        ),
      ],
    );
  }
}

/// Organ, mindful, compare, and insight layouts used by [EducationCard].
class EducationCardExtras {
  static Widget organ(FoodEducationCard card) =>
      EducationCardOrgan(card: card);
  static Widget mindful(FoodEducationCard card) =>
      EducationCardMindful(card: card);
  static Widget compare(FoodEducationCard card) =>
      EducationCardCompare(card: card);
  static Widget insight(FoodEducationCard card) =>
      EducationCardInsight(card: card);
}
