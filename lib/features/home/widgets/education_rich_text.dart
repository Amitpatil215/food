import 'package:flutter/material.dart';
import 'package:food/core/food_education.dart';
import 'package:food/theme/app_theme.dart';

/// Renders [EduPhrase] lists with mixed sizes and accent colors.
class EducationRichText extends StatelessWidget {
  const EducationRichText({
    super.key,
    required this.phrases,
    this.baseSize = 13,
    this.lineHeight = 1.4,
  });

  final List<EduPhrase> phrases;
  final double baseSize;
  final double lineHeight;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: baseSize,
          height: lineHeight,
          color: AppColors.textSecondary,
        ),
        children: phrases.map(_span).toList(),
      ),
    );
  }

  TextSpan _span(EduPhrase p) {
    return TextSpan(
      text: p.text,
      style: TextStyle(
        fontSize: p.large ? 26 : (p.bold ? baseSize + 1 : baseSize),
        fontWeight: p.large || p.bold ? FontWeight.w700 : FontWeight.w400,
        color: p.accent
            ? AppColors.accent
            : p.large
                ? AppColors.textPrimary
                : AppColors.textSecondary,
        height: lineHeight,
      ),
    );
  }
}
