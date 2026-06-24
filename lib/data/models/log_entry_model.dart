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
}
