import 'package:drift/drift.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/core/meal_time.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/data/repositories/food_repository.dart';
import 'package:uuid/uuid.dart';

class LogRepository {
  LogRepository(this._db, this._foodRepo);

  final AppDatabase _db;
  final FoodRepository _foodRepo;
  static const _uuid = Uuid();
  static const minPortionG = 10.0;

  Future<List<LogEntryModel>> getByDate(String date) async {
    final rows = await (_db.select(_db.logEntries)
          ..where((t) => t.date.equals(date)))
        .get();
    return sortEntriesByTime(rows.map(LogEntryModel.fromRow).toList());
  }

  /// Latest log strictly before [before] (any prior day or earlier same day).
  Future<LogEntryModel?> getLastEntryBefore(DateTime before) async {
    final rows = await (_db.select(_db.logEntries)
          ..where((t) => t.loggedAt.isSmallerThanValue(before))
          ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)])
          ..limit(1))
        .get();
    if (rows.isEmpty) return null;
    return LogEntryModel.fromRow(rows.first);
  }

  Future<List<String>> getRecentFoodIds({int limit = 10}) async {
    final rows = await (_db.select(_db.logEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)])
          ..limit(50))
        .get();
    final seen = <String>{};
    final ids = <String>[];
    for (final row in rows) {
      if (seen.add(row.foodItemId)) ids.add(row.foodItemId);
      if (ids.length >= limit) break;
    }
    return ids;
  }

  Future<LogEntryModel> add({
    required String foodItemId,
    required String date,
    required double portionGrams,
    DateTime? loggedAt,
    String? mealType,
  }) async {
    if (portionGrams < minPortionG) {
      throw ArgumentError('Portion must be at least ${minPortionG}g');
    }
    final day = parseLogDate(date);
    final at = loggedAt ?? defaultLogTimeForDay(day);
    final meal = mealType ?? mealTypeForTime(at);

    final entry = LogEntryModel(
      id: _uuid.v4(),
      foodItemId: foodItemId,
      date: date,
      mealType: meal,
      portionGrams: portionGrams,
      loggedAt: at,
      sortOrder: await _nextSortOrder(date),
    );
    await _db.into(_db.logEntries).insert(entry.toCompanion());
    return entry;
  }

  Future<void> updatePortion(String id, double portionGrams) async {
    if (portionGrams < minPortionG) {
      throw ArgumentError('Portion must be at least ${minPortionG}g');
    }
    await (_db.update(_db.logEntries)..where((t) => t.id.equals(id))).write(
      LogEntriesCompanion(portionGrams: Value(portionGrams)),
    );
  }

  Future<void> updateLoggedAt(String id, DateTime loggedAt) async {
    final meal = mealTypeForTime(loggedAt);
    await (_db.update(_db.logEntries)..where((t) => t.id.equals(id))).write(
      LogEntriesCompanion(
        loggedAt: Value(loggedAt),
        mealType: Value(meal),
      ),
    );
  }

  Future<void> delete(String id) async {
    await (_db.delete(_db.logEntries)..where((t) => t.id.equals(id))).go();
  }

  Future<DailyMacros> dailyMacrosForDate(String date) async {
    final entries = await getByDate(date);
    var macros = DailyMacros.zero;
    for (final entry in entries) {
      final food = await _foodRepo.getById(entry.foodItemId);
      if (food == null) continue;
      macros += _macrosForEntry(food, entry.portionGrams);
    }
    return macros;
  }

  DailyMacros _macrosForEntry(FoodItemModel food, double grams) {
    final scale = grams / 100;
    return DailyMacros(
      kcal: food.kcalPer100g * scale,
      protein: food.proteinPer100g * scale,
      fat: food.fatPer100g * scale,
      carbs: food.carbsPer100g * scale,
    );
  }

  Future<int> _nextSortOrder(String date) async {
    final expr = _db.logEntries.sortOrder.max();
    final query = _db.selectOnly(_db.logEntries)
      ..addColumns([expr])
      ..where(_db.logEntries.date.equals(date));
    final max = await query.map((r) => r.read(expr)).getSingleOrNull();
    return (max ?? -1) + 1;
  }

  Future<int> count() async {
    final expr = _db.logEntries.id.count();
    final query = _db.selectOnly(_db.logEntries)..addColumns([expr]);
    return query.map((row) => row.read(expr)!).getSingle();
  }
}
