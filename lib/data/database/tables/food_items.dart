import 'package:drift/drift.dart';

class FoodItems extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get imagePath => text()();
  TextColumn get imageSource => text()();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  TextColumn get tags => text()();
  RealColumn get kcalPer100g => real()();
  RealColumn get proteinPer100g => real()();
  RealColumn get fatPer100g => real()();
  RealColumn get carbsPer100g => real()();
  RealColumn get sugarG => real().withDefault(const Constant(0))();
  RealColumn get sodiumMg => real().withDefault(const Constant(0))();
  RealColumn get calciumMg => real().withDefault(const Constant(0))();
  RealColumn get ironMg => real().withDefault(const Constant(0))();
  RealColumn get fibreG => real().withDefault(const Constant(0))();
  TextColumn get vitamins => text().withDefault(const Constant('{}'))();
  RealColumn get defaultPortionG => real().withDefault(const Constant(100))();
  RealColumn get satietyScore => real().withDefault(const Constant(0.5))();
  IntColumn get satietyMinutes => integer().withDefault(const Constant(90))();
  TextColumn get glycemicProfile => text().withDefault(const Constant('medium'))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
