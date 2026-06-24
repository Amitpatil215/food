import 'package:drift/drift.dart';

import 'food_items.dart';

class LogEntries extends Table {
  TextColumn get id => text()();
  TextColumn get foodItemId => text().references(FoodItems, #id)();
  TextColumn get date => text()();
  TextColumn get mealType => text()();
  RealColumn get portionGrams => real()();
  DateTimeColumn get loggedAt => dateTime()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
