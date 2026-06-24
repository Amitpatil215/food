import 'package:flutter/material.dart';
import 'package:food/core/food_education.dart';
import 'package:food/features/home/widgets/education_card_extras.dart';
import 'package:food/features/home/widgets/education_rich_text.dart';
import 'package:food/theme/app_theme.dart';

/// Single education card with layout chosen by [FoodEducationCard.style].
class EducationCard extends StatelessWidget {
  const EducationCard({super.key, required this.card});

  final FoodEducationCard card;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              card.accent.withOpacity(0.12),
              AppColors.card,
            ],
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: switch (card.style) {
          EducationStyle.heroStat => _HeroStat(card: card),
          EducationStyle.pairing => _Pairing(card: card),
          EducationStyle.organ => EducationCardExtras.organ(card),
          EducationStyle.mindful => EducationCardExtras.mindful(card),
          EducationStyle.compare => EducationCardExtras.compare(card),
          EducationStyle.insight => EducationCardExtras.insight(card),
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.18),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
          color: color,
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.card});
  final FoodEducationCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CategoryChip(label: card.category, color: card.accent),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              card.statValue ?? '',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w800,
                color: card.accent,
                height: 1,
              ),
            ),
            const SizedBox(width: 4),
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                card.statUnit ?? '',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: card.accent,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
        Text(
          card.statFood ?? '',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: EducationRichText(phrases: card.phrases, baseSize: 12),
        ),
      ],
    );
  }
}

class _Pairing extends StatelessWidget {
  const _Pairing({required this.card});
  final FoodEducationCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CategoryChip(label: card.category, color: card.accent),
        const SizedBox(height: 6),
        _PairPill(label: card.pairBefore ?? '', muted: true),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Icon(Icons.arrow_downward, size: 14, color: card.accent),
        ),
        _PairPill(label: card.pairAfter ?? '', accent: card.accent),
        const SizedBox(height: 6),
        Expanded(
          child: EducationRichText(phrases: card.phrases, baseSize: 12),
        ),
      ],
    );
  }
}

class _PairPill extends StatelessWidget {
  const _PairPill({required this.label, this.muted = false, this.accent});

  final String label;
  final bool muted;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: muted ? AppColors.border.withOpacity(0.5) : accent!.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: muted ? AppColors.border : accent!.withOpacity(0.4),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: muted ? 13 : 15,
          fontWeight: FontWeight.w700,
          color: muted ? AppColors.textSecondary : accent,
        ),
      ),
    );
  }
}
