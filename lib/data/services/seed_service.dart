import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/models/food_item_model.dart';

/// Seeds food catalog from assets/data/foods.json on first install.
class SeedService {
  SeedService(this._db);

  final AppDatabase _db;

  static const _seedVersionKey = 'seed_version';

  Future<SeedResult> seedIfNeeded() async {
    final jsonStr = await rootBundle.loadString('assets/data/foods.json');
    final data = jsonDecode(jsonStr) as Map<String, dynamic>;
    final targetVersion = data['version'] as int;
    final stored = await _db.getMeta(_seedVersionKey);
    final storedVersion = stored == null ? 0 : int.tryParse(stored) ?? 0;

    if (storedVersion >= targetVersion) {
      return SeedResult(skipped: true, inserted: 0, version: storedVersion);
    }

    final foods = data['foods'] as List<dynamic>;
    var inserted = 0;

    for (final raw in foods) {
      final item = _parseSeedFood(raw as Map<String, dynamic>);
      final result = await _db.into(_db.foodItems).insert(
            item.toCompanion(),
            mode: InsertMode.insertOrIgnore,
          );
      if (result > 0) inserted++;
    }

    await _db.setMeta(_seedVersionKey, targetVersion.toString());
    return SeedResult(skipped: false, inserted: inserted, version: targetVersion);
  }

  FoodItemModel _parseSeedFood(Map<String, dynamic> json) {
    final vitamins = (json['vitamins'] as Map<String, dynamic>? ?? {}).map(
      (k, v) => MapEntry(k, (v as num).toDouble()),
    );

    return FoodItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imagePath: json['imageAsset'] as String,
      imageSource: 'asset',
      isCustom: false,
      tags: List<String>.from(json['tags'] as List),
      kcalPer100g: (json['kcalPer100g'] as num).toDouble(),
      proteinPer100g: (json['proteinPer100g'] as num).toDouble(),
      fatPer100g: (json['fatPer100g'] as num).toDouble(),
      carbsPer100g: (json['carbsPer100g'] as num).toDouble(),
      sugarG: (json['sugarG'] as num?)?.toDouble() ?? 0,
      sodiumMg: (json['sodiumMg'] as num?)?.toDouble() ?? 0,
      calciumMg: (json['calciumMg'] as num?)?.toDouble() ?? 0,
      ironMg: (json['ironMg'] as num?)?.toDouble() ?? 0,
      fibreG: (json['fibreG'] as num?)?.toDouble() ?? 0,
      vitamins: vitamins,
      defaultPortionG: (json['defaultPortionG'] as num).toDouble(),
      satietyScore: (json['satietyScore'] as num?)?.toDouble() ?? 0.5,
      satietyMinutes: json['satietyMinutes'] as int? ?? 90,
      glycemicProfile: json['glycemicProfile'] as String? ?? 'medium',
      createdAt: DateTime.now(),
    );
  }
}

class SeedResult {
  const SeedResult({
    required this.skipped,
    required this.inserted,
    required this.version,
  });

  final bool skipped;
  final int inserted;
  final int version;
}
