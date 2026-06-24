import 'package:drift/drift.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/models/log_entry_model.dart';

class LogRepository {
  LogRepository(this._db);

  final AppDatabase _db;

  Future<List<LogEntryModel>> getByDate(String date) async {
    final rows = await (_db.select(_db.logEntries)
          ..where((t) => t.date.equals(date))
          ..orderBy([
            (t) => OrderingTerm(expression: t.mealType),
            (t) => OrderingTerm(expression: t.sortOrder),
          ]))
        .get();
    return rows.map(LogEntryModel.fromRow).toList();
  }

  Future<int> count() async {
    final expr = _db.logEntries.id.count();
    final query = _db.selectOnly(_db.logEntries)..addColumns([expr]);
    return query.map((row) => row.read(expr)!).getSingle();
  }
}
