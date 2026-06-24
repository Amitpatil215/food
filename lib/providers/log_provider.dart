import 'package:flutter/foundation.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/constants/meal_type.dart';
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

  List<LogEntryModel> entriesForMeal(String mealType) =>
      _entries.where((e) => e.mealType == mealType).toList();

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

  Future<LogEntryModel> addLog({
    required String foodItemId,
    required DateTime date,
    String mealType = MealType.breakfast,
    double? portionGrams,
    DateTime? loggedAt,
  }) async {
    final food = await foodRepo.getById(foodItemId);
    if (food == null) throw StateError('Food not found');

    final entry = await logRepo.add(
      foodItemId: foodItemId,
      date: formatLogDate(date),
      mealType: mealType,
      portionGrams: portionGrams ?? food.defaultPortionG,
      loggedAt: loggedAt,
    );
    await reload();
    return entry;
  }

  Future<void> updatePortion(String entryId, double portionGrams) async {
    await logRepo.updatePortion(entryId, portionGrams);
    await reload();
  }

  Future<void> updateMeal(String entryId, String mealType) async {
    await logRepo.updateMeal(entryId, mealType);
    await reload();
  }

  Future<void> reorderMeal(
    String date,
    String mealType,
    List<String> orderedIds,
  ) async {
    await logRepo.reorder(date, mealType, orderedIds);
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
