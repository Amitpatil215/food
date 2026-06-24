import 'package:drift/drift.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/models/food_item_model.dart';

class FoodRepository {
  FoodRepository(this._db);

  final AppDatabase _db;

  Future<List<FoodItemModel>> getAll() async {
    final rows = await (_db.select(_db.foodItems)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    return rows.map(FoodItemModel.fromRow).toList();
  }

  Future<FoodItemModel?> getById(String id) async {
    final row = await (_db.select(_db.foodItems)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : FoodItemModel.fromRow(row);
  }

  Future<List<FoodItemModel>> getByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final rows = await (_db.select(_db.foodItems)
          ..where((t) => t.id.isIn(ids)))
        .get();
    final byId = {for (final r in rows) r.id: FoodItemModel.fromRow(r)};
    return ids.map((id) => byId[id]).whereType<FoodItemModel>().toList();
  }

  Future<List<FoodItemModel>> search(String query) async {
    final q = query.trim().toLowerCase();
    final all = await getAll();
    if (q.isEmpty) return all;
    return all.where((f) => f.name.toLowerCase().contains(q)).toList();
  }

  Future<void> insertCustom(FoodItemModel item) async {
    if (!item.isCustom) throw ArgumentError('Only custom foods can be inserted');
    await _db.into(_db.foodItems).insert(item.toCompanion());
  }

  Future<void> updateCustom(FoodItemModel item) async {
    if (!item.isCustom) throw StateError('Seed foods are read-only');
    final updated = await (_db.update(_db.foodItems)
          ..where((t) => t.id.equals(item.id) & t.isCustom.equals(true)))
        .write(item.toUpdateCompanion());
    if (updated == 0) throw StateError('Custom food not found: ${item.id}');
  }

  Future<void> deleteCustom(String id) async {
    final item = await getById(id);
    if (item == null || !item.isCustom) {
      throw StateError('Cannot delete seed or missing food');
    }
    if (await hasLogEntries(id)) {
      throw StateError('Cannot delete food with existing log entries');
    }
    await (_db.delete(_db.foodItems)..where((t) => t.id.equals(id))).go();
  }

  Future<bool> hasLogEntries(String foodItemId) async {
    final row = await (_db.select(_db.logEntries)
          ..where((t) => t.foodItemId.equals(foodItemId))
          ..limit(1))
        .getSingleOrNull();
    return row != null;
  }

  Future<int> count() => _db.foodCount();
}
