import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:food/data/database/app_database.dart';

/// Domain model for a food catalog item (seed or custom).
class FoodItemModel {
  const FoodItemModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.imageSource,
    required this.isCustom,
    required this.tags,
    required this.kcalPer100g,
    required this.proteinPer100g,
    required this.fatPer100g,
    required this.carbsPer100g,
    required this.sugarG,
    required this.sodiumMg,
    required this.calciumMg,
    required this.ironMg,
    required this.fibreG,
    required this.vitamins,
    required this.defaultPortionG,
    required this.satietyScore,
    required this.satietyMinutes,
    required this.glycemicProfile,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String imagePath;
  final String imageSource;
  final bool isCustom;
  final List<String> tags;
  final double kcalPer100g;
  final double proteinPer100g;
  final double fatPer100g;
  final double carbsPer100g;
  final double sugarG;
  final double sodiumMg;
  final double calciumMg;
  final double ironMg;
  final double fibreG;
  final Map<String, double> vitamins;
  final double defaultPortionG;
  final double satietyScore;
  final int satietyMinutes;
  final String glycemicProfile;
  final DateTime createdAt;

  double kcalForPortion(double grams) => kcalPer100g * grams / 100;
  double proteinForPortion(double grams) => proteinPer100g * grams / 100;
  double fatForPortion(double grams) => fatPer100g * grams / 100;
  double carbsForPortion(double grams) => carbsPer100g * grams / 100;
  double sugarForPortion(double grams) => sugarG * grams / 100;

  int satietyMinutesForPortion(double grams) =>
      (satietyMinutes * grams / defaultPortionG).round();

  bool get isAssetImage => imageSource == 'asset';

  factory FoodItemModel.fromRow(FoodItem row) {
    return FoodItemModel(
      id: row.id,
      name: row.name,
      imagePath: row.imagePath,
      imageSource: row.imageSource,
      isCustom: row.isCustom,
      tags: List<String>.from(jsonDecode(row.tags) as List),
      kcalPer100g: row.kcalPer100g,
      proteinPer100g: row.proteinPer100g,
      fatPer100g: row.fatPer100g,
      carbsPer100g: row.carbsPer100g,
      sugarG: row.sugarG,
      sodiumMg: row.sodiumMg,
      calciumMg: row.calciumMg,
      ironMg: row.ironMg,
      fibreG: row.fibreG,
      vitamins: (jsonDecode(row.vitamins) as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, (v as num).toDouble()),
      ),
      defaultPortionG: row.defaultPortionG,
      satietyScore: row.satietyScore,
      satietyMinutes: row.satietyMinutes,
      glycemicProfile: row.glycemicProfile,
      createdAt: row.createdAt,
    );
  }

  FoodItemsCompanion toCompanion() {
    return FoodItemsCompanion.insert(
      id: id,
      name: name,
      imagePath: imagePath,
      imageSource: imageSource,
      isCustom: Value(isCustom),
      tags: jsonEncode(tags),
      kcalPer100g: kcalPer100g,
      proteinPer100g: proteinPer100g,
      fatPer100g: fatPer100g,
      carbsPer100g: carbsPer100g,
      sugarG: Value(sugarG),
      sodiumMg: Value(sodiumMg),
      calciumMg: Value(calciumMg),
      ironMg: Value(ironMg),
      fibreG: Value(fibreG),
      vitamins: Value(jsonEncode(vitamins)),
      defaultPortionG: Value(defaultPortionG),
      satietyScore: Value(satietyScore),
      satietyMinutes: Value(satietyMinutes),
      glycemicProfile: Value(glycemicProfile),
      createdAt: createdAt,
    );
  }

  FoodItemsCompanion toUpdateCompanion() {
    return FoodItemsCompanion(
      id: Value(id),
      name: Value(name),
      imagePath: Value(imagePath),
      imageSource: Value(imageSource),
      isCustom: Value(isCustom),
      tags: Value(jsonEncode(tags)),
      kcalPer100g: Value(kcalPer100g),
      proteinPer100g: Value(proteinPer100g),
      fatPer100g: Value(fatPer100g),
      carbsPer100g: Value(carbsPer100g),
      sugarG: Value(sugarG),
      sodiumMg: Value(sodiumMg),
      calciumMg: Value(calciumMg),
      ironMg: Value(ironMg),
      fibreG: Value(fibreG),
      vitamins: Value(jsonEncode(vitamins)),
      defaultPortionG: Value(defaultPortionG),
      satietyScore: Value(satietyScore),
      satietyMinutes: Value(satietyMinutes),
      glycemicProfile: Value(glycemicProfile),
      createdAt: Value(createdAt),
    );
  }

  FoodItemModel copyWith({
    String? name,
    String? imagePath,
    String? imageSource,
    List<String>? tags,
    double? kcalPer100g,
    double? proteinPer100g,
    double? fatPer100g,
    double? carbsPer100g,
    double? sugarG,
    double? sodiumMg,
    double? calciumMg,
    double? ironMg,
    double? fibreG,
    Map<String, double>? vitamins,
    double? defaultPortionG,
    double? satietyScore,
    int? satietyMinutes,
    String? glycemicProfile,
  }) {
    return FoodItemModel(
      id: id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      imageSource: imageSource ?? this.imageSource,
      isCustom: isCustom,
      tags: tags ?? this.tags,
      kcalPer100g: kcalPer100g ?? this.kcalPer100g,
      proteinPer100g: proteinPer100g ?? this.proteinPer100g,
      fatPer100g: fatPer100g ?? this.fatPer100g,
      carbsPer100g: carbsPer100g ?? this.carbsPer100g,
      sugarG: sugarG ?? this.sugarG,
      sodiumMg: sodiumMg ?? this.sodiumMg,
      calciumMg: calciumMg ?? this.calciumMg,
      ironMg: ironMg ?? this.ironMg,
      fibreG: fibreG ?? this.fibreG,
      vitamins: vitamins ?? this.vitamins,
      defaultPortionG: defaultPortionG ?? this.defaultPortionG,
      satietyScore: satietyScore ?? this.satietyScore,
      satietyMinutes: satietyMinutes ?? this.satietyMinutes,
      glycemicProfile: glycemicProfile ?? this.glycemicProfile,
      createdAt: createdAt,
    );
  }
}
