import 'package:drift/drift.dart';
import 'package:food/data/database/app_database.dart';

/// Domain model for a logged meal entry.
class LogEntryModel {
  const LogEntryModel({
    required this.id,
    required this.foodItemId,
    required this.date,
    required this.mealType,
    required this.portionGrams,
    required this.loggedAt,
    required this.sortOrder,
  });

  final String id;
  final String foodItemId;
  final String date;
  final String mealType;
  final double portionGrams;
  final DateTime loggedAt;
  final int sortOrder;

  LogEntryModel copyWith({
    String? id,
    String? foodItemId,
    String? date,
    String? mealType,
    double? portionGrams,
    DateTime? loggedAt,
    int? sortOrder,
  }) {
    return LogEntryModel(
      id: id ?? this.id,
      foodItemId: foodItemId ?? this.foodItemId,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      portionGrams: portionGrams ?? this.portionGrams,
      loggedAt: loggedAt ?? this.loggedAt,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  factory LogEntryModel.fromRow(LogEntry row) {
    return LogEntryModel(
      id: row.id,
      foodItemId: row.foodItemId,
      date: row.date,
      mealType: row.mealType,
      portionGrams: row.portionGrams,
      loggedAt: row.loggedAt,
      sortOrder: row.sortOrder,
    );
  }

  LogEntriesCompanion toCompanion() {
    return LogEntriesCompanion.insert(
      id: id,
      foodItemId: foodItemId,
      date: date,
      mealType: mealType,
      portionGrams: portionGrams,
      loggedAt: loggedAt,
      sortOrder: Value(sortOrder),
    );
  }
}
