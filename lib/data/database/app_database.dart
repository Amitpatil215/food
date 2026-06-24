import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/app_meta.dart';
import 'tables/food_items.dart';
import 'tables/log_entries.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [FoodItems, LogEntries, AppMeta])
class AppDatabase extends _$AppDatabase {
  AppDatabase._(super.executor);

  factory AppDatabase() => AppDatabase._(_openConnection());

  @visibleForTesting
  factory AppDatabase.memory() => AppDatabase._(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  Future<String?> getMeta(String key) async {
    final row = await (select(appMeta)..where((t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> setMeta(String key, String value) async {
    await into(appMeta).insertOnConflictUpdate(
      AppMetaCompanion.insert(key: key, value: value),
    );
  }

  Future<int> foodCount() async {
    final count = countAll();
    final query = selectOnly(foodItems)..addColumns([count]);
    return query.map((row) => row.read(count)!).getSingle();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'food_db.sqlite'));
    return NativeDatabase(file);
  });
}
