import 'package:food/data/database/app_database.dart';
import 'package:food/data/models/food_item_model.dart';

class FoodRepository {
  FoodRepository(this._db);

  final AppDatabase _db;

  Future<List<FoodItemModel>> getAll() async {
    final rows = await _db.select(_db.foodItems).get();
    return rows.map(FoodItemModel.fromRow).toList();
  }

  Future<FoodItemModel?> getById(String id) async {
    final row = await (_db.select(_db.foodItems)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : FoodItemModel.fromRow(row);
  }

  Future<List<FoodItemModel>> search(String query) async {
    final q = query.trim().toLowerCase();
    final all = await getAll();
    if (q.isEmpty) return all;
    return all.where((f) => f.name.toLowerCase().contains(q)).toList();
  }

  Future<void> insertCustom(FoodItemModel item) async {
    await _db.into(_db.foodItems).insert(item.toCompanion());
  }

  Future<int> count() => _db.foodCount();
}
