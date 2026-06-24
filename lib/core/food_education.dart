import 'dart:math';

import 'package:flutter/material.dart';
import 'package:food/core/food_education_more.dart';
import 'package:food/core/food_education_portions.dart';
import 'package:food/core/food_education_wellness.dart';
import 'package:food/theme/app_theme.dart';

/// Visual layout for a home education card.
enum EducationStyle {
  heroStat,
  pairing,
  organ,
  mindful,
  compare,
  insight,
}

/// Inline phrase with optional emphasis for rich typography.
class EduPhrase {
  const EduPhrase(
    this.text, {
    this.large = false,
    this.accent = false,
    this.bold = false,
  });

  final String text;
  final bool large;
  final bool accent;
  final bool bold;
}

class FoodEducationCard {
  const FoodEducationCard({
    required this.id,
    required this.style,
    required this.category,
    required this.phrases,
    this.accent = AppColors.accent,
    this.icon,
    this.statValue,
    this.statUnit,
    this.statFood,
    this.pairBefore,
    this.pairAfter,
    this.organName,
    this.compareLeft,
    this.compareRight,
    this.compareLeftLabel,
    this.compareRightLabel,
  });

  final String id;
  final EducationStyle style;
  final String category;
  final List<EduPhrase> phrases;
  final Color accent;
  final IconData? icon;
  final String? statValue;
  final String? statUnit;
  final String? statFood;
  final String? pairBefore;
  final String? pairAfter;
  final String? organName;
  final String? compareLeft;
  final String? compareRight;
  final String? compareLeftLabel;
  final String? compareRightLabel;
}

List<FoodEducationCard> get allFoodEducationCards => [
      ...portionEducationCards,
      ...wellnessEducationCards,
      ...moreEducationCards,
    ];

/// Picks a fresh subset daily so Home feels dynamic but stable through the day.
List<FoodEducationCard> dailyEducationCards(DateTime date, {int count = 20}) {
  final dayOfYear = date.difference(DateTime(date.year)).inDays;
  final seed = date.year * 400 + dayOfYear;
  final rng = Random(seed);
  final pool = List<FoodEducationCard>.from(allFoodEducationCards)..shuffle(rng);
  return pool.take(count.clamp(1, pool.length)).toList();
}
