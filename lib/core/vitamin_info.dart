import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Reference daily values for % RDA bars (adult averages).
abstract final class RdaValues {
  static const vitA = 900.0;
  static const vitB12 = 2.4;
  static const vitC = 90.0;
  static const vitD = 600.0;
  static const vitB1 = 1.2;
  static const vitB6 = 1.7;
  static const vitB9 = 400.0;
  static const vitK = 120.0;
  static const biotin = 30.0;
  static const calcium = 1000.0;
  static const iron = 18.0;
}

/// Display metadata for vitamins/minerals.
class VitaminInfo {
  const VitaminInfo({
    required this.key,
    required this.label,
    required this.unit,
    required this.rda,
    required this.bodyFunction,
    required this.barColor,
  });

  final String key;
  final String label;
  final String unit;
  final double rda;
  final String bodyFunction;
  final Color barColor;

  double percentOfRda(double amount) =>
      rda <= 0 ? 0 : (amount / rda).clamp(0, 1.5);
}

final vitaminCatalog = <String, VitaminInfo>{
  'vitA': const VitaminInfo(
    key: 'vitA',
    label: 'Vitamin A',
    unit: 'IU',
    rda: RdaValues.vitA,
    bodyFunction: 'Eyes, skin',
    barColor: AppColors.fat,
  ),
  'vitB12': const VitaminInfo(
    key: 'vitB12',
    label: 'Vitamin B12',
    unit: 'mcg',
    rda: RdaValues.vitB12,
    bodyFunction: 'Nerves, energy',
    barColor: AppColors.protein,
  ),
  'vitC': const VitaminInfo(
    key: 'vitC',
    label: 'Vitamin C',
    unit: 'mg',
    rda: RdaValues.vitC,
    bodyFunction: 'Immunity',
    barColor: AppColors.carbs,
  ),
  'vitD': const VitaminInfo(
    key: 'vitD',
    label: 'Vitamin D',
    unit: 'IU',
    rda: RdaValues.vitD,
    bodyFunction: 'Bones, teeth',
    barColor: AppColors.accent,
  ),
  'vitB1': const VitaminInfo(
    key: 'vitB1',
    label: 'Vitamin B1',
    unit: 'mg',
    rda: RdaValues.vitB1,
    bodyFunction: 'Energy',
    barColor: AppColors.protein,
  ),
  'vitB6': const VitaminInfo(
    key: 'vitB6',
    label: 'Vitamin B6',
    unit: 'mg',
    rda: RdaValues.vitB6,
    bodyFunction: 'Brain',
    barColor: AppColors.protein,
  ),
  'vitB9': const VitaminInfo(
    key: 'vitB9',
    label: 'Folate',
    unit: 'mcg',
    rda: RdaValues.vitB9,
    bodyFunction: 'Blood',
    barColor: AppColors.carbs,
  ),
  'vitK': const VitaminInfo(
    key: 'vitK',
    label: 'Vitamin K',
    unit: 'mcg',
    rda: RdaValues.vitK,
    bodyFunction: 'Clotting',
    barColor: AppColors.carbs,
  ),
  'biotin': const VitaminInfo(
    key: 'biotin',
    label: 'Biotin',
    unit: 'mcg',
    rda: RdaValues.biotin,
    bodyFunction: 'Hair, skin, nails',
    barColor: AppColors.protein,
  ),
};
