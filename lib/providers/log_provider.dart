import 'package:flutter/foundation.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/core/meal_time.dart';
import 'package:food/core/timeline_utils.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/models/daily_macros.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/models/log_entry_model.dart';
import 'package:food/data/repositories/food_repository.dart';
import 'package:food/data/repositories/log_repository.dart';

class LogProvider extends ChangeNotifier {
  LogProvider({
    LogRepository? logRepository,
    FoodRepository? foodRepository,
  })  : _logRepo = logRepository,
        _foodRepo = foodRepository;

  final LogRepository? _logRepo;
  final FoodRepository? _foodRepo;

  LogRepository get logRepo => _logRepo ?? AppServices.instance.logRepository;
  FoodRepository get foodRepo =>
      _foodRepo ?? AppServices.instance.foodRepository;

  List<LogEntryModel> _entries = [];
  DailyMacros _dailyMacros = DailyMacros.zero;
  String? _loadedDate;
  bool _isLoading = false;
  String? _error;

  List<LogEntryModel> get entries => List.unmodifiable(_entries);
  DailyMacros get dailyMacros => _dailyMacros;
  String? get loadedDate => _loadedDate;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadForDate(DateTime date) async {
    final key = formatLogDate(date);
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _loadedDate = key;
      _entries = await logRepo.getByDate(key);
      _dailyMacros = await logRepo.dailyMacrosForDate(key);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> reload() async {
    if (_loadedDate == null) return;
    await loadForDate(parseLogDate(_loadedDate!));
  }

  Future<FoodItemModel?> foodForEntry(LogEntryModel entry) =>
      foodRepo.getById(entry.foodItemId);

  Future<LogEntryModel?> lastEntryBefore(DateTime before) =>
      logRepo.getLastEntryBefore(before);

  Future<LogEntryModel> addLog({
    required String foodItemId,
    required DateTime date,
    double? portionGrams,
    DateTime? loggedAt,
  }) async {
    final food = await foodRepo.getById(foodItemId);
    if (food == null) throw StateError('Food not found');

    final day = DateTime(date.year, date.month, date.day);
    final at = loggedAt ?? defaultLogTimeForDay(day);

    final entry = await logRepo.add(
      foodItemId: foodItemId,
      date: formatLogDate(day),
      portionGrams: portionGrams ?? food.defaultPortionG,
      loggedAt: at,
    );
    await reload();
    return entry;
  }

  Future<void> updatePortion(String entryId, double portionGrams) async {
    await logRepo.updatePortion(entryId, portionGrams);
    await reload();
  }

  Future<void> updateLoggedAt(String entryId, DateTime loggedAt) async {
    await logRepo.updateLoggedAt(entryId, loggedAt);
    await reload();
  }

  Future<void> nudgeEntryTime(String entryId, int deltaMinutes) async {
    LogEntryModel? found;
    for (final e in _entries) {
      if (e.id == entryId) {
        found = e;
        break;
      }
    }
    if (found == null) return;

    final day = parseLogDate(found.date);
    final next = shiftLogTime(found.loggedAt, deltaMinutes, day);
    if (next == found.loggedAt) return;

    await logRepo.updateLoggedAt(entryId, next);
    await reload();
  }

  Future<void> deleteLog(String entryId) async {
    await logRepo.delete(entryId);
    await reload();
  }

  Future<void> initialize() async {
    await loadForDate(DateTime.now());
  }
}
